import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'Engine/ReaderItems.dart';
import 'Engine/ReaderRequest.dart';
import 'Engine/ReaderSettings.dart';
import 'Components/ReadingPresence.dart';
import '../../Core/Shortcuts/KeyBindings.dart';
import '../../Core/State/State.dart';
import '../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../Utils/Extensions/ContextExtensions.dart';
import '../../Widgets/Components/EmptyState.dart';
import '../../Widgets/Components/ScreenState.dart';
import 'Components/ReaderControls.dart';
import 'Components/ReaderImage.dart';
import 'Components/ReaderPagedView.dart';
import 'Components/ReaderWebtoonView.dart';
import 'ReaderState.dart';

class ReaderScreen extends StatefulWidget {
  final ReaderRequest request;

  const ReaderScreen({super.key, required this.request});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen>
    with ScreenStateHost<ReaderScreen, ReaderState> {
  final _focus = FocusNode();
  bool? _spreadsSeen;

  @override
  ReaderState buildState() => ReaderState(widget.request);

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  final _since = DateTime.now().millisecondsSinceEpoch;

  @override
  Widget build(BuildContext context) => ReadingPresence(
    media: state.request.media,
    number: () => state.unit.number,
    since: _since,
    child: Watch(() => _build(context)),
  );

  Color _background(BuildContext context, String id) => switch (id) {
    'gray' => const Color(0xFF3A3A3A),
    'white' => Colors.white,
    'theme' => context.colorScheme.surface,
    _ => Colors.black,
  };

  ColorFilter? _filter(String id) => switch (id) {
    'grayscale' => const ColorFilter.matrix([
      0.2126, 0.7152, 0.0722, 0, 0, //
      0.2126, 0.7152, 0.0722, 0, 0,
      0.2126, 0.7152, 0.0722, 0, 0,
      0, 0, 0, 1, 0,
    ]),
    'invert' => const ColorFilter.matrix([
      -1, 0, 0, 0, 255, //
      0, -1, 0, 0, 255,
      0, 0, -1, 0, 255,
      0, 0, 0, 1, 0,
    ]),
    'sepia' => const ColorFilter.matrix([
      0.393, 0.769, 0.189, 0, 0, //
      0.349, 0.686, 0.168, 0, 0,
      0.272, 0.534, 0.131, 0, 0,
      0, 0, 0, 1, 0,
    ]),
    _ => null,
  };

  Widget _build(BuildContext context) {
    final settings = state.settings;
    state.settingsVersion.value;
    final size = MediaQuery.sizeOf(context);
    final wantSpreads =
        settings.doublePage && !settings.scrolls && size.width > size.height;
    if (_spreadsSeen != wantSpreads) {
      _spreadsSeen = wantSpreads;
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => mounted ? state.setSpreads(wantSpreads) : null,
      );
    }
    final filter = _filter(settings.filter);
    final body = state.loading.value
        ? const Center(child: CircularProgressIndicator())
        : state.error.value != null && state.segments.isEmpty
        ? EmptyState(
            icon: Icons.error_outline_rounded,
            failed: true,
            title: getString.readerFailed,
            message: state.error.value,
            actionLabel: getString.retry,
            onAction: state.retry,
          )
        : _content(settings, filter);
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) unawaited(state.snapshot());
      },
      child: Scaffold(
        backgroundColor: _background(context, settings.background),
        body: KeyboardListener(
          focusNode: _focus,
          autofocus: true,
          onKeyEvent: _key,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Positioned.fill(
                key: const ValueKey('reader-body'),
                child: RepaintBoundary(
                  key: state.shotKey,
                  child: !state.loading.value && state.segments.isNotEmpty
                      ? _taps(settings, body)
                      : body,
                ),
              ),
              if (settings.dim > 0)
                Positioned.fill(
                  key: const ValueKey('reader-dim'),
                  child: IgnorePointer(
                    child: ColoredBox(
                      color: Colors.black.withValues(alpha: settings.dim / 100),
                    ),
                  ),
                ),
              if (settings.tintStrength > 0)
                Positioned.fill(
                  key: const ValueKey('reader-tint'),
                  child: IgnorePointer(
                    child: ColoredBox(
                      color: Color(0xFF000000 | settings.tint)
                          .withValues(alpha: settings.tintStrength / 100),
                    ),
                  ),
                ),
              if (!state.loading.value && settings.pageNumber)
                Watch(
                  key: const ValueKey('reader-number'),
                  () => _pageNumber(context),
                ),
              Positioned.fill(
                key: const ValueKey('reader-flash'),
                child: Watch(() {
                  final color = state.flash.value;
                  return color == null
                      ? const SizedBox.shrink()
                      : IgnorePointer(child: ColoredBox(color: color));
                }),
              ),
              Positioned.fill(
                key: const ValueKey('reader-controls'),
                child: ReaderControls(state: state),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _content(ReaderSettings settings, ColorFilter? filter) {
    final view = settings.scrolls
        ? ReaderWebtoonView(
            key: ValueKey('w-${state.generation.value}'),
            state: state,
          )
        : ReaderPagedView(
            key: ValueKey('p-${state.generation.value}'),
            state: state,
          );
    final scoped = ReaderCropScope(
      enabled: settings.cropBorders,
      quality: settings.filterQuality,
      wide: ReaderWide(
        mode: settings.widePages,
        invert: settings.wideInvert,
        stacked: settings.scrolls,
        rightFirst: state.rightFirst,
      ),
      onShape: state.noteShape,
      onLongPress: settings.longPressSave ? state.openPageSheet : null,
      child: view,
    );
    final shown = filter == null
        ? scoped
        : ColorFiltered(colorFilter: filter, child: scoped);
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => state.touchDown(),
      onPointerUp: (_) => state.touchUp(),
      onPointerCancel: (_) => state.touchUp(),
      child: shown,
    );
  }

  Widget _taps(ReaderSettings settings, Widget child) => LayoutBuilder(
    builder: (context, box) => GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTapUp: (d) {
        final at = Offset(
          d.localPosition.dx / box.maxWidth,
          d.localPosition.dy / box.maxHeight,
        );
        final action = state.controlsVisible.value
            ? TapAction.menu
            : tapActionFor(
                settings.tapZones,
                at,
                invert: settings.invertTaps,
                reversed: settings.reversed,
                topDown: settings.scrolls || settings.vertical,
              );
        _act(action);
      },
      child: child,
    ),
  );

  void _act(TapAction action) {
    switch (action) {
      case TapAction.menu:
        state.toggleControls();
      case TapAction.next:
        _move(1);
      case TapAction.previous:
        _move(-1);
      case TapAction.none:
    }
  }

  void _move(int direction) => state.move(direction);

  Widget _pageNumber(BuildContext context) {
    final count = state.pageCount;
    if (count == 0 || state.controlsVisible.value) {
      return const PositionedDirectional(
        key: ValueKey('reader-number'),
        start: 0,
        top: 0,
        child: SizedBox.shrink(),
      );
    }
    return PositionedDirectional(
      key: const ValueKey('reader-number'),
      start: 0,
      end: 0,
      bottom: 6,
      child: IgnorePointer(
        child: SafeArea(
          top: false,
          child: Center(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 2,
                ),
                child: Text(
                  '${state.page + 1} / $count',
                  style: context.textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static int? _zoomStep(LogicalKeyboardKey key) {
    if (key == LogicalKeyboardKey.equal ||
        key == LogicalKeyboardKey.add ||
        key == LogicalKeyboardKey.numpadAdd) {
      return 1;
    }
    if (key == LogicalKeyboardKey.minus ||
        key == LogicalKeyboardKey.numpadSubtract) {
      return -1;
    }
    if (key == LogicalKeyboardKey.digit0 || key == LogicalKeyboardKey.numpad0) {
      return 0;
    }
    return null;
  }

  void _key(KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) return;
    final action = KeyBindings.match(BindingGroup.reader, event);
    if (action == null) {
      final step = _zoomStep(event.logicalKey);
      if (step != null) state.keyZoom(step);
      return;
    }
    if (event is KeyRepeatEvent && !action.repeat) return;
    final reversed = state.settings.reversed;
    switch (action.id) {
      case 'readerRight':
        _move(reversed ? -1 : 1);
      case 'readerLeft':
        _move(reversed ? 1 : -1);
      case 'readerNextPage':
        _move(1);
      case 'readerPreviousPage':
        _move(-1);
      case 'readerControls':
        state.toggleControls();
      case 'readerNextChapter':
        state.openNextChapter();
      case 'readerPreviousChapter':
        state.openPreviousChapter();
      case 'readerScrollDown':
        state.smallStep(1);
      case 'readerScrollUp':
        state.smallStep(-1);
      case 'readerFirstPage':
        state.goToEdge(last: false);
      case 'readerLastPage':
        state.goToEdge(last: true);
    }
  }
}
