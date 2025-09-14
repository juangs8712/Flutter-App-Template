part of 'navigation_bar_cubit.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final
class NavigationBarState extends Equatable {
  final int selectedIndex;

  const NavigationBarState({this.selectedIndex = 0});
  // -----------------------------------------------------
  @override
  List<Object> get props => [selectedIndex];
  // -----------------------------------------------------
  NavigationBarState copyWith({
    int? selectedIndex,
  }) {
    return NavigationBarState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~