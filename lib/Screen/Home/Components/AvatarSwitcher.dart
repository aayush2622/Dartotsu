import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../Core/State/State.dart';
import '../../../Utils/Animation/WidgetAnimations.dart';
import '../../../Utils/Extensions/ContextExtensions.dart';

class AvatarSwitcher extends StatefulWidget {
  final String id;
  final double size;
  final Widget child;
  final ValueChanged<int> onSwitch;
  final String? Function(int step) nameOf;

  const AvatarSwitcher({
    super.key,
    required this.id,
    required this.child,
    required this.onSwitch,
    required this.nameOf,
    this.size = 52,
  });

  @override
  State<AvatarSwitcher> createState() => _AvatarSwitcherState();
}

class _AvatarSwitcherState extends State<AvatarSwitcher> {
  static const _distance = 18.0;
  static const _velocity = 250.0;

  /// Shared so the name outlives the page rebuild a switch causes.
  static final _label = Live<String?>(null);
  static Timer? _hide;

  final _direction = 1.live;
  double _dragged = 0;

  void _show(String? name, {bool briefly = false}) {
    _hide?.cancel();
    _label.value = name;
    if (briefly) {
      _hide = Timer(const Duration(milliseconds: 1400), () {
        _label.value = null;
      });
    }
  }

  void _drag(DragUpdateDetails details) {
    _dragged += details.delta.dy;
    _show(
      _dragged.abs() > _distance ? widget.nameOf(_dragged < 0 ? 1 : -1) : null,
    );
  }

  void _cancel() {
    _dragged = 0;
    _show(null);
  }

  void _end(DragEndDetails details) {
    final velocity = details.primaryVelocity ?? 0;
    final step = velocity.abs() > _velocity
        ? (velocity < 0 ? 1 : -1)
        : _dragged.abs() > _distance
        ? (_dragged < 0 ? 1 : -1)
        : 0;
    _dragged = 0;
    if (step == 0) return _show(null);
    _direction.value = step;
    _show(widget.nameOf(step), briefly: true);
    unawaited(HapticFeedback.selectionClick());
    widget.onSwitch(step);
  }

  Widget _transition(Widget child, Animation<double> animation) {
    final incoming = child.key == ValueKey(widget.id);
    final from = _direction.peek * (incoming ? 0.9 : -0.9);
    return SlideTransition(
      position: Tween(
        begin: Offset(0, from),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
      child: FadeTransition(opacity: animation, child: child),
    );
  }

  Widget _name(BuildContext context) => PositionedDirectional(
    end: 0,
    top: widget.size + 2,
    width: 200,
    child: IgnorePointer(
      child: Watch(() {
        final name = _label.value;
        return AppSwitcher(
          child: name == null
              ? const SizedBox.shrink()
              : Align(
                  key: ValueKey(name),
                  alignment: AlignmentDirectional.centerEnd,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: context.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelMedium,
                    ),
                  ),
                ),
        );
      }),
    ),
  );

  @override
  Widget build(BuildContext context) => Watch(
    () => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onVerticalDragUpdate: _drag,
      onVerticalDragEnd: _end,
      onVerticalDragCancel: _cancel,
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: ClipRect(
                child: AnimatedSwitcher(
                  duration: animDuration(260),
                  transitionBuilder: _transition,
                  layoutBuilder: (current, previous) => Stack(
                    alignment: Alignment.center,
                    children: [...previous, ?current],
                  ),
                  child: KeyedSubtree(
                    key: ValueKey(widget.id),
                    child: Center(child: widget.child),
                  ),
                ),
              ),
            ),
            _name(context),
          ],
        ),
      ),
    ),
  );
}
