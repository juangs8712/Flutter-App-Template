
part of 'app_router.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
@immutable
final class RoutePath{
  final String root;
  final String path;

  // -----------------------------------------------------
  const RoutePath({required this.root, this.path = ''});
  // -----------------------------------------------------
  String get route {
    return '$root$path';
  }
  // -----------------------------------------------------
  @override
  String toString() {
    return route;
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~