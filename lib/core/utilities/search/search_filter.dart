
part of 'search.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// [SearchFilter]
/// A base class representing a generic search filter with pagination support.
///
/// Fields:
/// - filter (String): The search query or filter string. Defaults to an empty string.
/// - pagination [Pagination]: The pagination information (skip and limit). Defaults to a new Pagination instance.
///
/// Methods:
/// - copyWith({String? filter, Pagination? pagination}): Returns a new SearchFilter with updated values.
/// - props: Used for value comparison (from Equatable).
class SearchFilter<T> extends Equatable {
  /// The search filter value, can be any type, usually a String.
  /// Typically used for search queries or filter criteria.
  final T filter;
  final Pagination pagination;

  // -----------------------------------------------------
  const SearchFilter({
    required this.filter,
    this.pagination = const Pagination(),
  });
  // -----------------------------------------------------
  @override
  List<Object?> get props => [filter, pagination];
  // -----------------------------------------------------
  SearchFilter<T> copyWith({
    T? filter,
    Pagination? pagination,
  }) {
    return SearchFilter(
      filter     : filter     ?? this.filter,
      pagination : pagination ?? this.pagination,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~