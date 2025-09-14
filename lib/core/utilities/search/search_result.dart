
part of 'search.dart';

/// [SearchResult]`<R, T>`
/// A generic class representing the result of a search, including items, total count, and pagination.
/// 
/// Extends: SearchFilter`<T>` where T is the type of the filter used for the search, usually a String.
/// Mixes in: EquatableMixin
/// 
/// Fields:
/// 
/// - items (List`<R>`): The list of items returned by the search. Defaults to an empty list.
/// - totalCount (int): The total number of items matching the search. Defaults to -1.
/// 
/// Methods:
/// - hasMore: Returns true if there are more items to fetch based on pagination and total count.
/// - nextPage: Returns a new SearchResult with pagination advanced to the next page, if available.
/// - previousPage: Returns a new SearchResult with pagination moved to the previous page.
/// - copyWith({String? filter, Pagination? pagination, List`<T>`? items, int? totalCount}): Returns a new SearchResult with updated values.
/// - props: Used for value comparison (from EquatableMixin).
class SearchResult<R, T> extends SearchFilter<T> with EquatableMixin {
  final List<R> items;
  final int totalCount;

  // -----------------------------------------------------
  const SearchResult({
    required super.filter,
    super.pagination = const Pagination(),
    this.items = const[],
    this.totalCount = -1,
  });
  // -----------------------------------------------------
  @override
  List<Object?> get props => [filter, pagination,items, totalCount];
  // -----------------------------------------------------
  /// Indicates if there are more items to fetch based on pagination and total count.
  /// 
  /// Returns true if there are more items to fetch or when [totalCount] == -1, false otherwise.
  bool get hasMore =>  ((pagination.page * items.length < totalCount) || totalCount == -1);
  // -----------------------------------------------------
  SearchResult<R, T> get nextPage {
    if (!hasMore) return this;

    return copyWith( pagination: pagination.next );
  }
  // -----------------------------------------------------
  SearchResult<R, T> get previousPage => copyWith( pagination: pagination.previous );
  // -----------------------------------------------------
  @override
  SearchResult<R, T> copyWith({
    T? filter,
    Pagination? pagination,
    List<R>? items,
    int? totalCount,
  }) {
    return SearchResult<R, T>(
      filter     : filter     ?? this.filter,
      pagination : pagination ?? this.pagination,
      items      : items      ?? this.items,
      totalCount : totalCount ?? this.totalCount,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~