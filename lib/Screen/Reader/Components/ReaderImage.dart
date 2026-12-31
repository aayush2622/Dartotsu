import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:dartotsu_extension_bridge/dartotsu_extension_bridge.dart';
import 'package:dartotsu_image_rust/dartotsu_image_rust.dart';
import 'package:flutter/material.dart';

import '../Engine/BorderCrop.dart';
import '../Engine/ReaderImageLoader.dart';
import '../../../Core/State/State.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../../Logger.dart';
import '../../../Utils/Extensions/ContextExtensions.dart';
import '../../../Utils/Functions/NavigateToScreen.dart';
import '../../Webview/WebView.dart';

class ReaderWide {
  /// `off`, `split` or `rotate`.
  final String mode;
  final bool invert;

  /// Scrolling modes stack the two halves of a split page.
  final bool stacked;
  final bool rightFirst;

  const ReaderWide({
    this.mode = 'off',
    this.invert = false,
    this.stacked = false,
    this.rightFirst = false,
  });

  @override
  bool operator ==(Object other) =>
      other is ReaderWide &&
      other.mode == mode &&
      other.invert == invert &&
      other.stacked == stacked &&
      other.rightFirst == rightFirst;

  @override
  int get hashCode => Object.hash(mode, invert, stacked, rightFirst);
}

enum _Shape { whole, half, stacked, rotated }

class ReaderCropScope extends InheritedWidget {
  final bool enabled;
  final String quality;
  final ReaderWide wide;
  final void Function(String url, bool wide)? onShape;
  final void Function(BuildContext context, PageUrl page)? onLongPress;

  const ReaderCropScope({
    super.key,
    required this.enabled,
    this.quality = 'medium',
    this.wide = const ReaderWide(),
    this.onShape,
    this.onLongPress,
    required super.child,
  });

  static ReaderCropScope? _find(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ReaderCropScope>();

  static ReaderWide wideOf(BuildContext context) =>
      _find(context)?.wide ?? const ReaderWide();

  static void Function(BuildContext context, PageUrl page)? longPressOf(
    BuildContext context,
  ) => context
      .dependOnInheritedWidgetOfExactType<ReaderCropScope>()
      ?.onLongPress;

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ReaderCropScope>()?.enabled ??
      false;

  static String qualityOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ReaderCropScope>()?.quality ??
      'medium';

  @override
  bool updateShouldNotify(ReaderCropScope old) =>
      old.enabled != enabled ||
      old.quality != quality ||
      old.wide != wide ||
      (old.onLongPress == null) != (onLongPress == null);
}

class ReaderImage extends StatefulWidget {
  final PageUrl page;
  final BoxFit fit;
  final Alignment alignment;
  final double? width;
  final double? height;
  final double placeholderHeight;
  final ValueChanged<Size>? onSize;

  /// The side of a split wide page to show: 0 left, 1 right.
  final int? half;

  const ReaderImage({
    super.key,
    required this.page,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.width,
    this.height,
    this.placeholderHeight = 480,
    this.onSize,
    this.half,
  });

  @override
  State<ReaderImage> createState() => _ReaderImageState();
}

class _ReaderImageState extends State<ReaderImage> {
  final attempt = 0.live;
  final slow = false.live;
  Timer? _slowTimer;
  final crop = Live<BorderCropInfo?>(null);
  ImageStream? _cropStream;
  ImageStreamListener? _cropListener;
  ImageStream? _sizeStream;
  ImageStreamListener? _sizeListener;
  final natural = Live<Size?>(null);
  Disposer? _cropWatch;
  bool _shown = false;
  bool _logged = false;
  bool _refetched = false;

  @override
  void initState() {
    super.initState();
    _watch();
    _cropWatch = onChange(crop, (_) => _emitSize());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncCrop();
    _syncSize();
  }

  void _detachSize() {
    final listener = _sizeListener;
    final stream = _sizeStream;
    _sizeStream = null;
    _sizeListener = null;
    if (listener == null || stream == null) return;
    try {
      stream.removeListener(listener);
    } catch (_) {}
  }

  void _syncSize() {
    _detachSize();
    if (widget.onSize == null &&
        widget.half == null &&
        ReaderCropScope.wideOf(context).mode == 'off' &&
        widget.fit != BoxFit.fitWidth &&
        ReaderImageLoader.aspectProbe == null) {
      return;
    }
    final stream = _baseProvider(context)
        .resolve(createLocalImageConfiguration(context));
    late final ImageStreamListener listener;
    listener = ImageStreamListener((info, _) {
      if (identical(_sizeListener, listener)) {
        stream.removeListener(listener);
        _sizeStream = null;
        _sizeListener = null;
      }
      natural.value = Size(
        info.image.width.toDouble(),
        info.image.height.toDouble(),
      );
      _emitSize();
    }, onError: (_, _) => _detachSize());
    _sizeStream = stream;
    _sizeListener = listener;
    stream.addListener(listener);
  }

  Size _cropped(Size size) {
    final rect = crop.value?.rect;
    return rect == null
        ? size
        : Size(size.width * rect.width, size.height * rect.height);
  }

  _Shape _shape(Size? size) {
    if (size == null) return _Shape.whole;
    if (widget.half != null) return _Shape.half;
    final wide = ReaderCropScope.wideOf(context);
    final shown = _cropped(size);
    if (shown.width <= shown.height) return _Shape.whole;
    if (wide.mode == 'split' && wide.stacked) return _Shape.stacked;
    final screen = MediaQuery.sizeOf(context);
    if (wide.mode == 'rotate' && screen.height >= screen.width) {
      return _Shape.rotated;
    }
    return _Shape.whole;
  }

  void _emitSize() {
    final size = natural.value;
    if (size == null || !mounted) return;
    if (size.width > 0) {
      ReaderImageLoader.aspectProbe?.call(
        widget.page.url,
        size.height / size.width,
      );
    }
    final cropped = _cropped(size);
    context.getInheritedWidgetOfExactType<ReaderCropScope>()?.onShape?.call(
      widget.page.url,
      cropped.width > cropped.height,
    );
    final shown = switch (_shape(size)) {
      _Shape.whole => cropped,
      _Shape.half => Size(cropped.width / 2, cropped.height),
      _Shape.stacked => Size(cropped.width / 2, cropped.height * 2),
      _Shape.rotated => Size(cropped.height, cropped.width),
    };
    if (widget.fit == BoxFit.fitWidth && shown.width > 0) {
      ReaderImageLoader.noteAspect(widget.page.url, shown.height / shown.width);
    }
    widget.onSize?.call(shown);
  }

  ImageProvider _baseProvider(BuildContext context) {
    final wide = ReaderCropScope.wideOf(context);
    // Half a page or a turned page fills the width, so it needs more pixels.
    final sharper =
        widget.half != null ||
        wide.mode == 'rotate' ||
        (wide.mode == 'split' && wide.stacked);
    final decode = widget.fit == BoxFit.fitWidth
        ? (MediaQuery.sizeOf(context).width *
                  MediaQuery.devicePixelRatioOf(context) *
                  (sharper ? 2 : 1))
              .round()
              .clamp(320, sharper ? 4800 : 2400)
        : null;
    final base = ReaderImageLoader.providerFor(widget.page);
    return decode == null
        ? base
        : ResizeImage(base, width: decode, policy: ResizeImagePolicy.fit);
  }

  ImageProvider _provider(BuildContext context, String quality) {
    if (quality != 'lanczos' || !DartotsuImageRust.isSupported) {
      return _baseProvider(context);
    }
    final size = MediaQuery.sizeOf(context);
    final ratio = MediaQuery.devicePixelRatioOf(context);
    final width = (size.width * ratio).round();
    final height = (size.height * ratio).round();
    final (maxW, maxH) = switch (widget.fit) {
      BoxFit.fitWidth => (width, 0),
      BoxFit.fitHeight => (0, height),
      _ => (width, height),
    };
    final long = math.max(width, height);
    final (cutW, cutH) = switch (_shape(natural.value)) {
      _Shape.whole => (maxW, maxH),
      _Shape.half => (maxW * 2, maxH * 2),
      _Shape.stacked => (maxW * 2, 0),
      _Shape.rotated => (long, long),
    };
    return DartotsuScaledImage(
      id: widget.page.url,
      loadFile: () => ReaderImageLoader.fileFor(widget.page),
      maxWidth: cutW,
      maxHeight: cutH,
    );
  }

  FilterQuality _filterQuality(String quality) => switch (quality) {
    'none' => FilterQuality.none,
    'low' => FilterQuality.low,
    'high' => FilterQuality.high,
    'lanczos' => FilterQuality.high,
    _ => FilterQuality.medium,
  };

  void _detachCrop() {
    final listener = _cropListener;
    final stream = _cropStream;
    _cropStream = null;
    _cropListener = null;
    if (listener == null || stream == null) return;
    try {
      stream.removeListener(listener);
    } catch (_) {}
  }

  void _syncCrop() {
    _detachCrop();
    if (!ReaderCropScope.of(context)) {
      crop.value = null;
      return;
    }
    final key = widget.page.url;
    final cached = BorderCropCache.get(key);
    if (cached != null) {
      crop.value = cached;
      return;
    }
    crop.value = null;
    final stream = _baseProvider(context)
        .resolve(createLocalImageConfiguration(context));
    late final ImageStreamListener listener;
    listener = ImageStreamListener((info, _) async {
      if (identical(_cropListener, listener)) {
        stream.removeListener(listener);
        _cropStream = null;
        _cropListener = null;
      }
      final width = info.image.width.toDouble();
      final height = info.image.height.toDouble();
      final rect = await detectBorders(info.image);
      final result = BorderCropInfo(rect, width, height);
      BorderCropCache.put(key, result);
      if (mounted && widget.page.url == key) crop.value = result;
    }, onError: (_, _) => _detachCrop());
    _cropStream = stream;
    _cropListener = listener;
    stream.addListener(listener);
  }

  @override
  void didUpdateWidget(ReaderImage old) {
    super.didUpdateWidget(old);
    if (old.page.url != widget.page.url) {
      _shown = false;
      _logged = false;
      _refetched = false;
      natural.value = null;
      _watch();
      _syncCrop();
      _syncSize();
    } else if (old.half != widget.half) {
      _syncSize();
    }
  }

  @override
  void dispose() {
    _cropWatch?.dispose();
    _detachSize();
    _detachCrop();
    _slowTimer?.cancel();
    super.dispose();
  }

  void _watch() {
    slow.value = false;
    _slowTimer?.cancel();
    _slowTimer = Timer(const Duration(seconds: 8), () {
      if (mounted && !_shown) slow.value = true;
    });
  }

  Future<void> _solveCloudflare() async {
    await navigateToPage<void>(context, WebView(url: widget.page.url));
    if (mounted) await _retry();
  }

  Future<void> _retry() async {
    _shown = false;
    final scaled = _provider(context, ReaderCropScope.qualityOf(context));
    await ReaderImageLoader.forget(widget.page);
    if (!mounted) return;
    await scaled.evict();
    attempt.value++;
    _watch();
  }

  /// A page that downloaded but would not decode is usually a broken copy in
  /// the cache, so it is fetched once more.
  Future<void> _refetch(Object error) async {
    final url = widget.page.url;
    try {
      final file = await ReaderImageLoader.fileFor(widget.page);
      var size = 0;
      var head = '';
      if (file != null) {
        size = await file.length();
        final bytes = await file
            .openRead(0, 16)
            .fold<List<int>>([], (all, part) => all..addAll(part));
        head = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ');
      }
      logger(
        'Page would not decode ($size bytes, $head): $url: $error',
        tag: 'READER',
        logLevel: LogLevel.error,
      );
    } on FileSystemException catch (e) {
      logger('Page would not decode: $url: $error ($e)', tag: 'READER');
    }
    if (mounted && widget.page.url == url) await _retry();
  }

  @override
  Widget build(BuildContext context) => Watch(() => _build(context));

  Widget _build(BuildContext context) {
    final quality = ReaderCropScope.qualityOf(context);
    final provider = _provider(context, quality);
    final fQuality = _filterQuality(quality);
    final info = crop.value;
    final rect = info?.rect;
    final size = natural.value;
    final pixels = info != null ? Size(info.width, info.height) : size;
    final shape = _shape(size);
    final cut = rect != null || (shape != _Shape.whole && pixels != null);
    final image = Image(
      key: ValueKey('${widget.page.url}#${attempt.value}'),
      image: provider,
      fit: cut ? BoxFit.fill : widget.fit,
      alignment: cut ? Alignment.center : widget.alignment,
      width: cut ? pixels!.width : widget.width,
      height: cut ? pixels!.height : widget.height,
      gaplessPlayback: true,
      filterQuality: fQuality,
      frameBuilder: (context, child, frame, sync) {
        if (frame == null) return _box(_loading());
        _shown = true;
        if (!_logged) {
          _logged = true;
          logger('Reader image shown: ${widget.page.url}', tag: 'READER');
        }
        return child;
      },
      errorBuilder: (context, error, _) {
        final downloadError = ReaderImageLoader.errorOf(widget.page);
        if (downloadError == null && !_refetched) {
          _refetched = true;
          WidgetsBinding.instance.addPostFrameCallback((_) => _refetch(error));
          return _box(_loading());
        }
        _shown = true;
        return _box(_failure(context, downloadError ?? '$error'));
      },
    );
    if (!cut) return _press(image);
    final base = rect ?? const Rect.fromLTWH(0, 0, 1, 1);
    Widget half(int side) => _part(
      Rect.fromLTWH(
        base.left + side * base.width / 2,
        base.top,
        base.width / 2,
        base.height,
      ),
      image,
    );
    final wide = ReaderCropScope.wideOf(context);
    final first = wide.rightFirst ? 1 : 0;
    final content = switch (shape) {
      _Shape.whole => _part(base, image),
      _Shape.half => half(widget.half!),
      _Shape.stacked => Column(
        mainAxisSize: MainAxisSize.min,
        children: [half(first), half(1 - first)],
      ),
      _Shape.rotated => RotatedBox(
        quarterTurns: wide.invert ? 3 : 1,
        child: _part(base, image),
      ),
    };
    return _press(
      FittedBox(fit: widget.fit, alignment: widget.alignment, child: content),
    );
  }

  /// The [area] of the page, in fractions of its width and height.
  Widget _part(Rect area, Widget image) {
    final wf = area.width;
    final hf = area.height;
    return ClipRect(
      child: Align(
        alignment: Alignment(
          wf >= 1 ? 0 : -1 + 2 * area.left / (1 - wf),
          hf >= 1 ? 0 : -1 + 2 * area.top / (1 - hf),
        ),
        widthFactor: wf,
        heightFactor: hf,
        child: image,
      ),
    );
  }

  Widget _press(Widget child) {
    final handler = ReaderCropScope.longPressOf(context);
    if (handler == null) return child;
    return GestureDetector(
      behavior: HitTestBehavior.deferToChild,
      onLongPress: () => handler(context, widget.page),
      child: child,
    );
  }

  Widget _loading() => Watch(() {
    final value = ReaderImageLoader.progressOf(widget.page.url).value;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 160,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 6,
              color: Colors.white,
              backgroundColor: Colors.white24,
            ),
          ),
        ),
        if (value != null) ...[
          const SizedBox(height: 8),
          Text(
            '${(value * 100).round()}%',
            style: context.textTheme.labelMedium?.copyWith(
              color: Colors.white70,
            ),
          ),
        ],
        if (slow.value) ...[
          const SizedBox(height: 12),
          Text(
            getString.readerSlowPage,
            style: context.textTheme.bodySmall?.copyWith(color: Colors.white54),
          ),
          const SizedBox(height: 8),
          _reload(),
        ],
      ],
    );
  });

  Widget _reload() => FilledButton.tonalIcon(
    onPressed: _retry,
    icon: const Icon(Icons.refresh_rounded),
    label: Text(getString.retry),
  );

  Widget _failure(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.broken_image_rounded,
            color: Colors.white70,
            size: 40,
          ),
          const SizedBox(height: 8),
          Text(
            getString.readerPageFailed,
            style: context.textTheme.bodyMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            text,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: context.textTheme.bodySmall?.copyWith(color: Colors.white60),
          ),
          const SizedBox(height: 12),
          _reload(),
          TextButton.icon(
            onPressed: _solveCloudflare,
            icon: const Icon(Icons.language_rounded, size: 18),
            label: Text(getString.readerCloudflare),
          ),
        ],
      ),
    );
  }

  Widget _box(Widget child) => LayoutBuilder(
    builder: (context, box) {
      final given = widget.width;
      final width = given != null && given.isFinite
          ? given
          : box.hasBoundedWidth
          ? box.maxWidth
          : widget.placeholderHeight;
      final aspect = widget.fit == BoxFit.fitWidth
          ? ReaderImageLoader.aspectOf(widget.page.url) ??
                ReaderImageLoader.averageAspect
          : null;
      final height =
          widget.height ??
          (aspect != null && width.isFinite
              ? width * aspect
              : widget.placeholderHeight);
      return SizedBox(
        width: box.hasBoundedWidth ? widget.width ?? double.infinity : width,
        height: height,
        child: Center(child: child),
      );
    },
  );
}
