
part of 'app_router.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Represents a route definition within the application's navigation hierarchy.
///
/// This class helps structure routes as a tree, allowing for easy construction
/// of full paths and relative definition paths required by routers like [GoRouter].
final class AppRoute {
  /// The path segment for this route. 
  /// 
  /// Can be a root path (e.g., '/') or a segment (e.g., 'details').
  final String path;

  /// The parent route in the hierarchy, if any.
  /// 
  /// Used to calculate the [fullPath].
  final AppRoute? parent;

  // -----------------------------------------------------
  /// Creates a new [AppRoute] with a [path] and an optional [parent].
  const AppRoute({required this.path, this.parent});

  // -----------------------------------------------------
  /// The path string used when defining routes in the router configuration.
  ///
  /// If this route has a [parent], leading slashes are removed as strictly required
  /// by some router configurations for sub-routes.
  String get definitionPath => (path.startsWith('/') && parent != null) ? path.substring(1) : path;

  // -----------------------------------------------------
  /// The full absolute path from the root to this route.
  ///
  /// Recursively concatenates parent paths.
  String get fullPath {
    if (parent == null) return path;
    final parentPath = parent!.fullPath;
    final separator = (parentPath.endsWith('/') || path.startsWith('/')) ? '' : '/';
    return '$parentPath$separator$path';
  }
  
  // -----------------------------------------------------
  /// Replaces route parameters (e.g., `:id`) with actual values.
  ///
  /// Usage:
  /// ```dart
  /// route.withParams({'id': '123'})
  /// ```
  String withParams(Map<String, String> params) {
    String resultingPath = fullPath;
    
    params.forEach((key, value) {
      // Find the marker with the colon (e.g., :id)
      // and replace it with the actual value.
      resultingPath = resultingPath.replaceFirst(':$key', value);
    });
    
    return resultingPath;
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~