
// -----------------------------------------------------
/// Divide una lista en chunks de tamaño fijo.
List<List<T>> chunk<T>(List<T> list, int chunkSize) {
  if (chunkSize <= 0) {
    return [list];
  }

  final List<List<T>> result = [];
  for (var i = 0; i < list.length; i += chunkSize) {
    var end = (i + chunkSize < list.length) ? i + chunkSize : list.length;
    result.add(list.sublist(i, end));
  }
  return result;
}
// -----------------------------------------------------