/// The main tabs Back walks through, newest last. Every tab is in it once, so
/// the walk always ends: a tab opened again moves to the end. The tab the walk
/// ends on is decided here and nowhere else.
class TabTrail {
  final _past = <int>[];

  void visit({required int from, required int to}) {
    if (from == to) return;
    _past
      ..remove(from)
      ..remove(to)
      ..add(from);
  }

  /// Takes the tab to go back to, or null on the last one.
  int? back() => _past.isEmpty ? null : _past.removeLast();

  void clear() => _past.clear();
}
