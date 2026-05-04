extension InterableExtensions<T> on Iterable<T> {
  Iterable<T> intersperse(T element) sync* {
    final Iterator<T> iterator = this.iterator;
    if (iterator.moveNext()) {
      yield iterator.current;
      while (iterator.moveNext()) {
        yield element;
        yield iterator.current;
      }
    }
  }

  Iterable<T> intersperseOuter(T element) sync* {
    final Iterator<T> iterator = this.iterator;
    if (isNotEmpty) {
      yield element;
    }
    while (iterator.moveNext()) {
      yield iterator.current;
      yield element;
    }
  }
}
