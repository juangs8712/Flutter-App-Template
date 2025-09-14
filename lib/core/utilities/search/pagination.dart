part of 'search.dart';

/// [Pagination]
/// A class representing pagination information for search/filter operations.
/// 
/// Fields:
/// 
/// - page (int): The number of items to page. Defaults to 0.
/// - pageSize (int): The maximum number of items to return. Defaults to 20.
/// 
/// Methods:
/// 
/// - next: Returns a new Pagination with page increased by pageSize.
/// - previous: Returns a new Pagination with page decreased by pageSize, or the same object if page is 0.
/// - copyWith({int? page, int? pageSize}): Returns a new Pagination with updated values.
/// - props: Used for value comparison (from Equatable).
class Pagination extends Equatable {
  final int page;
  final int pageSize;

  // -----------------------------------------------------
  const Pagination({
    this.page = 1,
    this.pageSize = 20
  });
  // -----------------------------------------------------
  @override
  List<Object?> get props => [page, pageSize ];
  // -----------------------------------------------------
  /// Devuelve un nuevo [Pagination] con [page] = [page] + [1].
  /// 
  /// El [pageSize] no se modifica.
  Pagination get next {
    return Pagination(
      page  : page + 1,
      pageSize : pageSize,
    );
  }
  // -----------------------------------------------------
  /// Devuelve un nuevo [Pagination] con [page] = [page] - [1].
  /// 
  /// - El [pageSize] no se modifica.
  /// - Si [page] es 1, devuelve el mismo objeto.
  Pagination get previous {
    if (page == 1) return this;

    return Pagination(
      page  : page - 1,
      pageSize : pageSize,
    );
  }
  // -----------------------------------------------------
  Pagination copyWith({
    int? page,
    int? pageSize,
  }) {
    return Pagination(
      page     : page     ?? this.page,
      pageSize : pageSize ?? this.pageSize,
    );
  }
  // -----------------------------------------------------
  /// Devuelve un `Map<String, String>` con los valores de [page] y [pageSize].
  /// 
  /// Ejemplo de salida:
  /// ```dart
  /// {
  ///   'page': '1',
  ///   'pageSize': '20',
  /// }
  /// ```
  Map<String, String> toMap() {
    return {
      'page'      : page.toString(),
      'page_size' : pageSize.toString(),
    };
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~