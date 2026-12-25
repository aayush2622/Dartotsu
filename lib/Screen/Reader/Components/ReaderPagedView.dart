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
  }

  @override
  void dispose() {
    if (state.jumper == _jump) state.jumper = null;
    _controller.dispose();
    super.dispose();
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
      HapticFeedback.selectionClick();
      SystemSound.play(SystemSoundType.click);
    }
    _lastPage = index;
    state.onVisible(index);
  }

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
          final child = _page(context, items[i], settings);
          if (!curl) return child;
          return AnimatedBuilder(
            animation: _controller,
            child: child,
            builder: (context, content) {
              double position = i.toDouble();
              if (_controller.hasClients && _controller.position.haveDimensions) {
                position = _controller.page ?? position;
              }
              final delta = (position - i).clamp(-1.0, 1.0);
              final absDelta = delta.abs();
              if (absDelta < 0.001) return content!;

              final dir = settings.reversed ? -1.0 : 1.0;
              final angle = delta * dir * 1.15;
              final pivot = (delta * dir > 0)
                  ? Alignment.centerLeft
                  : Alignment.centerRight;
              final matrix = Matrix4.identity()
                ..setEntry(3, 2, 0.0014)
                ..rotateY(angle);
              final shade = (absDelta * 0.45).clamp(0.0, 0.45);
              return Transform(
                alignment: pivot,
                transform: matrix,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    content!,
                    IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: pivot == Alignment.centerLeft
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            end: pivot == Alignment.centerLeft
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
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
        },
      ),
    );
  }

  Widget _page(BuildContext context, ReaderItem item, ReaderSettings settings) {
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
          key: ValueKey('${page.chapter}-${page.page}'),
          page: page.url,
          scale: settings.scale,
          doubleTap: settings.doubleTapZoom,
          onZoom: (z) => _zoomed.value = z,
        );
    }
  }
}
