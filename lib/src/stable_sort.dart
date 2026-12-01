/// Sorts [list] in place, keeping the order of equal elements, as Java's
/// Arrays.sort does for objects.
void stableSort<T extends Comparable<T>>(List<T> list) {
  if (list.length < 2) {
    return;
  }
  final buffer = List<T>.of(list);
  _mergeSort(buffer, list, 0, list.length);
}

/// Sorts [target] in the range [start, end), using [source] as scratch space.
/// [source] and [target] must have the same elements in the range on entry.
void _mergeSort<T extends Comparable<T>>(
  List<T> source,
  List<T> target,
  int start,
  int end,
) {
  if (end - start < 2) {
    return;
  }
  final middle = start + ((end - start) >> 1);
  // Sort both halves into source, then merge them into target.
  _mergeSort(target, source, start, middle);
  _mergeSort(target, source, middle, end);
  var left = start;
  var right = middle;
  for (var i = start; i < end; i++) {
    if (left < middle &&
        (right >= end || source[left].compareTo(source[right]) <= 0)) {
      target[i] = source[left++];
    } else {
      target[i] = source[right++];
    }
  }
}
