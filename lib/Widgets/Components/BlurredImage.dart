import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:image/image.dart' as img;

import '../../Core/State/State.dart';
import '../../Logger.dart';
import '../../Utils/Animation/WidgetAnimations.dart';
import '../../Utils/Lru.dart';

class BlurredImage extends StatefulWidget {
  final String url;
  final String? fallback;
  final double saturation;
  final bool animated;

  const BlurredImage({
    super.key,
    required this.url,
    this.fallback,
    this.saturation = 1,
    this.animated = false,
  });

  static final _done = Lru<String, ui.Image>(24);
  static final _pending = <String, Future<ui.Image?>>{};

  static ui.Image? peek(String url, double saturation) =>
      _done['$saturation|$url'];

  static Future<ui.Image?> load(String url, double saturation) {
    final key = '$saturation|$url';
    final hit = _done[key];
    if (hit != null) return SynchronousFuture(hit);
    return _pending[key] ??= () async {
      try {
        final file = File(url).isAbsolute
            ? File(url)
            : await DefaultCacheManager().getSingleFile(url);
        final small = await _shrink(await file.readAsBytes());
        final raw = await compute(_blur, (small, saturation));
        final out = await _decode(raw);
        _done[key] = out;
        return out;
      } catch (e) {
        logger('Blurred image failed: $e');
        return null;
      } finally {
        unawaited(_pending.remove(key));
      }
    }();
  }

  static final _movies = Lru<String, _Movie>(3);
  static final _moviesPending = <String, Future<_Movie?>>{};
  static final _stills = <String>{};

  static Future<_Movie?> _loadMovie(String url, double saturation) {
    final key = '$saturation|$url';
    final hit = _movies[key];
    if (hit != null) return SynchronousFuture(hit);
    if (_stills.contains(key)) return SynchronousFuture(null);
    return _moviesPending[key] ??= () async {
      try {
        final file = File(url).isAbsolute
            ? File(url)
            : await DefaultCacheManager().getSingleFile(url);
        final shrunk = await _shrinkFrames(await file.readAsBytes());
        if (shrunk == null) {
          _stills.add(key);
          return null;
        }
        final raws = await compute(_blurAll, (shrunk.$1, saturation));
        final images = <ui.Image>[];
        for (final raw in raws) {
          images.add(await _decode(raw));
        }
        var elapsed = 0;
        final ends = [for (final delay in shrunk.$2) elapsed += delay];
        final out = _Movie(images, ends);
        _movies[key] = out;
        return out;
      } catch (e) {
        logger('Animated blurred image failed: $e');
        return null;
      } finally {
        unawaited(_moviesPending.remove(key));
      }
    }();
  }

  @override
  State<BlurredImage> createState() => _BlurredImageState();
}

class _Movie {
  final List<ui.Image> frames;
  final List<int> ends;

  _Movie(this.frames, this.ends);

  int get total => ends.last;

  ui.Image at(int milliseconds) {
    final t = milliseconds % total;
    for (var i = 0; i < ends.length; i++) {
      if (t < ends[i]) return frames[i];
    }
    return frames.last;
  }
}

const _maxFrames = 96;
const _minDelay = 40;

Future<(List<_Raw>, List<int>)?> _shrinkFrames(Uint8List bytes) async {
  final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
  final descriptor = await ui.ImageDescriptor.encoded(buffer);
  try {
    final portrait = descriptor.height > descriptor.width;
    final codec = await descriptor.instantiateCodec(
      targetWidth: portrait ? _side : null,
      targetHeight: portrait ? null : _side,
    );
    try {
      final count = codec.frameCount;
      if (count < 2) return null;
      final step = (count / _maxFrames).ceil();
      final raws = <_Raw>[];
      final delays = <int>[];
      for (var i = 0; i < count; i++) {
        final frame = await codec.getNextFrame();
        final delay = frame.duration.inMilliseconds < _minDelay
            ? _minDelay
            : frame.duration.inMilliseconds;
        if (i % step == 0) {
          final data = await frame.image.toByteData();
          raws.add((
            frame.image.width,
            frame.image.height,
            data!.buffer.asUint8List(),
          ));
          delays.add(delay);
        } else {
          delays[delays.length - 1] += delay;
        }
        frame.image.dispose();
      }
      return (raws, delays);
    } finally {
      codec.dispose();
    }
  } finally {
    descriptor.dispose();
    buffer.dispose();
  }
}

List<_Raw> _blurAll((List<_Raw>, double) input) => [
  for (final raw in input.$1) _blur((raw, input.$2)),
];

typedef _Raw = (int, int, Uint8List);

const _side = 160;

Future<_Raw> _shrink(Uint8List bytes) async {
  final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
  final descriptor = await ui.ImageDescriptor.encoded(buffer);
  final portrait = descriptor.height > descriptor.width;
  final codec = await descriptor.instantiateCodec(
    targetWidth: portrait ? _side : null,
    targetHeight: portrait ? null : _side,
  );
  final image = (await codec.getNextFrame()).image;
  final data = await image.toByteData();
  final out = (image.width, image.height, data!.buffer.asUint8List());
  image.dispose();
  codec.dispose();
  descriptor.dispose();
  buffer.dispose();
  return out;
}

Future<ui.Image> _decode(_Raw raw) {
  final done = Completer<ui.Image>();
  ui.decodeImageFromPixels(
    raw.$3,
    raw.$1,
    raw.$2,
    ui.PixelFormat.rgba8888,
    done.complete,
  );
  return done.future;
}

_Raw _blur((_Raw, double) input) {
  final ((width, height, pixels), saturation) = input;
  var small = img.Image.fromBytes(
    width: width,
    height: height,
    bytes: pixels.buffer,
    numChannels: 4,
    order: img.ChannelOrder.rgba,
  );
  small = img.gaussianBlur(small, radius: 9);
  if (saturation != 1) small = img.adjustColor(small, saturation: saturation);
  return (
    small.width,
    small.height,
    small.getBytes(order: img.ChannelOrder.rgba),
  );
}

class _BlurredImageState extends State<BlurredImage>
    with SingleTickerProviderStateMixin {
  Ticker? _ticker;
  late final _image = Live<ui.Image?>(
    BlurredImage.peek(widget.url, widget.saturation),
  );
  late final _instant = _image.value != null;
  int _run = 0;

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void didUpdateWidget(BlurredImage old) {
    super.didUpdateWidget(old);
    if (old.url != widget.url || old.saturation != widget.saturation) {
      _start();
    }
  }

  @override
  void dispose() {
    _ticker?.dispose();
    super.dispose();
  }

  void _stop() {
    _ticker?.dispose();
    _ticker = null;
  }

  void _play(_Movie movie) {
    _stop();
    ui.Image? shown;
    _ticker = createTicker((elapsed) {
      final frame = movie.at(elapsed.inMilliseconds);
      if (identical(frame, shown)) return;
      shown = frame;
      _image.value = frame;
    })..start();
  }

  void _start() {
    final run = ++_run;
    final url = widget.url;
    final fallback = widget.fallback;
    _stop();
    unawaited(() async {
      var used = url;
      var out = await BlurredImage.load(url, widget.saturation);
      if (out == null && fallback != null && fallback != url) {
        used = fallback;
        out = await BlurredImage.load(fallback, widget.saturation);
      }
      if (!mounted || run != _run || out == null) return;
      _image.value = out;
      if (!widget.animated || animationsOff) return;
      final movie = await BlurredImage._loadMovie(used, widget.saturation);
      if (movie != null && mounted && run == _run) _play(movie);
    }());
  }

  @override
  Widget build(BuildContext context) => Watch(() {
    final image = _image.value;
    return AnimatedOpacity(
      opacity: image == null ? 0 : 1,
      duration: _instant ? Duration.zero : animDuration(350),
      child: image == null
          ? const SizedBox.expand()
          : RawImage(
              image: image,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              filterQuality: FilterQuality.low,
            ),
    );
  });
}
