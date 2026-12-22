import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../Core/Device/TvMode.dart';

/// Where focus was on a page: the item, the keys around it (which find it
/// again after the page rebuilt it) and its place on screen.
class FocusMark {
  final FocusNode _node;
  final List<Object?> _path;
  final Rect? _rect;

  FocusMark._(this._node, this._path, this._rect);

  static FocusMark? of(FocusNode? node) {
    while (node is FocusScopeNode) {
      node = node.focusedChild;
    }
    if (node == null || !(node.context?.mounted ?? false)) return null;
    return FocusMark._(node, _pathOf(node), _rectOf(node));
  }

  /// The value keys above [node], innermost first.
  static List<Object?> _pathOf(FocusNode node) {
    final path = <Object?>[];
    node.context?.visitAncestorElements((e) {
      final key = e.widget.key;
      if (key is ValueKey) path.add(key);
      return e.widget is! Navigator;
    });
    return path;
  }

  static Rect? _rectOf(FocusNode node) {
    final box = node.context?.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }

  /// The item [candidates] has for this mark: the item itself, else the
  /// nearest one in the same row, else the nearest one on the page. Two items
  /// under the same keys (a card and its button) are told apart by their size.
  ({FocusNode node, bool exact})? find(Iterable<FocusNode> candidates) {
    FocusNode? best;
    var exact = false;
    var bestShared = -1;
    var bestDistance = double.infinity;
    for (final node in candidates) {
      final path = _pathOf(node);
      var shared = 0;
      while (shared < path.length &&
          shared < _path.length &&
          path[path.length - 1 - shared] == _path[_path.length - 1 - shared]) {
        shared++;
      }
      final whole = shared == path.length && shared == _path.length;
      if (whole && identical(node, _node)) return (node: node, exact: true);
      final same = whole && path.isNotEmpty;
      final rect = _rectOf(node);
      final distance = rect == null || _rect == null
          ? double.maxFinite
          : (rect.center - _rect.center).distanceSquared +
                (same && rect.size != _rect.size ? 1e9 : 0);
      if (exact && !same) continue;
      if (same && !exact ||
          shared > bestShared ||
          shared == bestShared && distance < bestDistance) {
        best = node;
        exact = same;
        bestShared = shared;
        bestDistance = distance;
      }
    }
    return best == null ? null : (node: best, exact: exact);
  }
}

/// In TV mode, puts focus back on the item a page, sheet or dialog was opened
/// from. The page may still be rebuilding (a shelf reloading), so it looks
/// again for a moment, unless a key is pressed or something else opens.
class FocusReturn extends NavigatorObserver {
  FocusReturn._();

  static final instance = FocusReturn._();

  static const _step = Duration(milliseconds: 100);
  static const _steps = 7;

  static int _run = 0;

  final _marks = Expando<FocusMark>();

  static FocusScopeNode? _scopeOf(Route<dynamic>? route) {
    final context = route is ModalRoute ? route.subtreeContext : null;
    return context == null
        ? null
        : FocusScope.of(context, createDependency: false);
  }

  static void cancel() => _run++;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    cancel();
    if (!isTvMode || previousRoute == null) return;
    _marks[previousRoute] = FocusMark.of(_scopeOf(previousRoute));
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _returnTo(previousRoute);

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) =>
      _returnTo(previousRoute);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) =>
      cancel();

  void _returnTo(Route<dynamic>? route) {
    if (!isTvMode || route == null) return;
    final mark = _marks[route];
    if (mark == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (route.isCurrent) bring(mark, () => _scopeOf(route), route);
    });
  }

  /// Moves focus to [mark]'s item in [scope], or to the first item without a
  /// mark. [skip] leaves items out; [orElse] runs when nothing was found.
  static void bring(
    FocusMark? mark,
    FocusScopeNode? Function() scope,
    Route<dynamic>? route, {
    bool Function(FocusNode node)? skip,
    VoidCallback? orElse,
  }) {
    final run = ++_run;
    bool pressed(KeyEvent event) {
      if (event is KeyDownEvent) cancel();
      return false;
    }

    HardwareKeyboard.instance.addHandler(pressed);
    unawaited(
      _seek(
        run,
        mark,
        scope,
        route,
        skip,
        orElse,
      ).whenComplete(() => HardwareKeyboard.instance.removeHandler(pressed)),
    );
  }

  static Future<void> _seek(
    int run,
    FocusMark? mark,
    FocusScopeNode? Function() scope,
    Route<dynamic>? route,
    bool Function(FocusNode node)? skip,
    VoidCallback? orElse,
  ) async {
    FocusNode? placed;
    var exact = false;
    for (var i = 0; i < _steps; i++) {
      if (i > 0) await Future<void>.delayed(_step);
      if (run != _run || !isTvMode) return;
      if (route != null && !route.isCurrent) return;
      final primary = FocusManager.instance.primaryFocus;
      if (_isText(primary)) return;
      if (exact && identical(primary, placed)) continue;
      final from = scope();
      if (from == null) return;
      final items = from.traversalDescendants.where(
        (n) => !_isText(n) && !(skip?.call(n) ?? false),
      );
      final found = mark == null ? _first(items) : mark.find(items);
      if (found == null) continue;
      exact = found.exact;
      placed = found.node;
      if (!identical(primary, placed)) placed.requestFocus();
    }
    if (placed == null) orElse?.call();
  }

  /// The first item on screen below [parent].
  static FocusNode? topmost(FocusNode parent) =>
      _first(parent.traversalDescendants)?.node;

  static ({FocusNode node, bool exact})? _first(Iterable<FocusNode> items) {
    FocusNode? first;
    Rect? at;
    for (final node in items) {
      final rect = FocusMark._rectOf(node);
      if (rect == null) continue;
      if (at == null ||
          rect.top < at.top ||
          rect.top == at.top && rect.left < at.left) {
        first = node;
        at = rect;
      }
    }
    return first == null ? null : (node: first, exact: true);
  }

  static bool _isText(FocusNode? node) {
    final context = node?.context;
    return context != null &&
        (context.widget is EditableText ||
            context.findAncestorWidgetOfExactType<EditableText>() != null);
  }
}
