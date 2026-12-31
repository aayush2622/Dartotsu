import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../Engine/ReaderItems.dart';
import '../Engine/ReaderSettings.dart';
import '../../../Core/State/State.dart';
import '../../../Utils/Animation/WidgetAnimations.dart';
import '../ReaderState.dart';
import 'OverscrollNext.dart';
import 'ReaderGapView.dart';
import 'ReaderImage.dart';
import 'ReaderZoom.dart';

class ReaderPagedView extends StatefulWidget {
  final ReaderState state;

  const ReaderPagedView({super.key, required this.state});

  @override
  State<ReaderPagedView> createState() => _ReaderPagedViewState();
}

class _ReaderPagedViewState extends State<ReaderPagedView> {
  late final PageController _controller;
  final _zoomed = false.live;
  int _lastPage = 0;

  ReaderState get state => widget.state;

  @override
  void initState() {
    super.initState();
    _lastPage = state.current.value;
    _controller = PageController(initialPage: _lastPage);
    state.jumper = _jump;
    state.snapper = _snap;
  }

  @override
  void dispose() {
    if (state.jumper == _jump) state.jumper = null;
    if (state.snapper == _snap) state.snapper = null;
    _controller.dispose();
    super.dispose();
  }

  void _snap(int index) {
    _lastPage = index;
    if (_controller.hasClients) _controller.jumpToPage(index);
  }

  Future<void> _jump(int index) async {
    if (!_controller.hasClients) return;
    if (state.settings.animate && (index - state.current.value).abs() <= 1) {
      await _controller.animateToPage(
        index,
        duration: animDuration(state.settings.pageCurl ? 380 : 220),
        curve: Curves.easeOutCubic,
      );
    } else {
      _controller.jumpToPage(index);
    }
  }

  void _onPageChanged(int index) {
    if (index != _lastPage && state.settings.pageTurnSound) {
      unawaited(HapticFeedback.selectionClick());
      unawaited(SystemSound.play(SystemSoundType.click));
    }
    _lastPage = index;
    state.onVisible(index);
  }

  // One tree shape at rest and in motion, or a swipe rebuilds the page and loses its zoom.
  Widget _curled(int index, Widget child, ReaderSettings settings) =>
      AnimatedBuilder(
        animation: _controller,
        child: child,
        builder: (context, content) {
          final page =
              _controller.hasClients && _controller.position.haveDimensions
              ? _controller.page ?? index.toDouble()
              : index.toDouble();
          var delta = (page - index).clamp(-1.0, 1.0);
          if (delta.abs() < 0.001) delta = 0;
          final turn = delta * (settings.reversed ? -1.0 : 1.0);
          final spine = turn < 0 ? Alignment.centerRight : Alignment.centerLeft;
          final shade = delta.abs() * 0.45;
          return Transform(
            alignment: spine,
            transform: turn == 0
                ? Matrix4.identity()
                : (Matrix4.identity()
                    ..setEntry(3, 2, 0.0014)
                    ..rotateY(turn * 1.15)),
            child: Stack(
              fit: StackFit.expand,
              children: [
                content!,
                if (delta != 0)
                  IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: spine,
                          end: -spine,
                          colors: [
                            Colors.black.withValues(alpha: shade),
                            Colors.black.withValues(alpha: shade * 0.25),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      );

  @override
  Widget build(BuildContext context) => Watch(() => _build(context));

  Widget _build(BuildContext context) {
    final settings = state.settings;
    final items = state.items.toList();
    final zoomed = _zoomed.value;
    final curl = settings.pageCurl && !settings.vertical;
    state.settingsVersion.value;
    return OverscrollNext(
      state: state,
      child: PageView.builder(
        controller: _controller,
        reverse: settings.reversed,
        scrollDirection: settings.vertical ? Axis.vertical : Axis.horizontal,
        physics: zoomed
            ? const NeverScrollableScrollPhysics()
            : const PageScrollPhysics(),
        itemCount: items.length,
        onPageChanged: _onPageChanged,
        itemBuilder: (context, i) {
          final child = _page(context, items[i], settings, i);
          return curl ? _curled(i, child, settings) : child;
        },
      ),
    );
  }

  Widget _page(
    BuildContext context,
    ReaderItem item,
    ReaderSettings settings,
    int index,
  ) {
    switch (item) {
      case ReaderGap gap:
        return ReaderGapView(state: state, gap: gap, fill: true);
      case ReaderSpread spread:
        final pair = [spread.first, spread.second];
        final ordered = settings.reversed ? pair.reversed.toList() : pair;
        return Row(
          children: [
            for (var n = 0; n < ordered.length; n++)
              Expanded(
                child: ReaderImage(
                  key: ValueKey('${ordered[n].chapter}-${ordered[n].page}'),
                  page: ordered[n].url,
                  width: double.infinity,
                  height: double.infinity,
                  alignment: n == 0
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                ),
              ),
          ],
        );
      case ReaderPage page:
        return ReaderZoom(
          key: ValueKey('${page.chapter}-${page.page}-${page.half}'),
          page: page.url,
          half: page.half,
          scale: settings.scale,
          doubleTap: settings.doubleTapZoom,
          onZoom: (z) => _zoomed.value = z,
          keys: state.zoomKey,
          active: () =>
              _controller.hasClients && _controller.page?.round() == index,
        );
    }
  }
}
