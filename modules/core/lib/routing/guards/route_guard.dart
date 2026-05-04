import 'package:core/routing/utils/route_definition.dart';
import 'package:go_router/go_router.dart';

/// A guard that can redirect to a different route or allow the current route to proceed.
///
/// The [call] method should return:
/// * `null` to allow the current route to proceed without redirection
/// * A valid route definition to redirect to that route
///
/// Example:
/// ```dart
/// class AuthGuard extends RouteGuard {
///   @override
///   Future<RouteDefinition?> call(GoRouterState state) async {
///     if (!isAuthenticated) {
///       return FAuthenticationRoutes.login; // Redirect to login route
///     }
///     return null; // Allow current route to proceed
///   }
/// }
/// ```
abstract class RouteGuard {
  Future<RouteDefinition?> call(GoRouterState state);
}
