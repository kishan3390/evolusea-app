import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:core/routing/utils/route_definition.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_user/domain/model/profile.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:f_authentication/routing/routes.dart';
import 'package:go_router/go_router.dart';

class AccountSetupGuard implements RouteGuard {
  const AccountSetupGuard({
    required this.onboardingRoute,
    this.maintenanceModeRoute,
    this.forcedUpdateRoute,
  });

  final RouteDefinition onboardingRoute;
  final RouteDefinition? maintenanceModeRoute;
  final RouteDefinition? forcedUpdateRoute;

  @override
  Future<RouteDefinition?> call(GoRouterState state) async {
    final AuthService authService = getIt<AuthService>();

    // Skip if already on forced update route - forced update takes priority
    if (forcedUpdateRoute != null &&
        (state.name == forcedUpdateRoute!.name || state.topRoute?.name == forcedUpdateRoute!.name)) {
      return null;
    }

    // Skip if already on maintenance mode route - maintenance mode takes priority
    if (maintenanceModeRoute != null &&
        (state.name == maintenanceModeRoute!.name || state.topRoute?.name == maintenanceModeRoute!.name)) {
      return null;
    }

    if (state.name == FAuthenticationRoutes.verifyEmail.name ||
        state.topRoute?.name == FAuthenticationRoutes.verifyEmail.name) {
      return null;
    }
    if (state.name == onboardingRoute.name || state.topRoute?.name == onboardingRoute.name) {
      return null;
    }
    final LoggedUser? currentUser = authService.currentUser;
    if (currentUser == null) {
      return null;
    }
    if (currentUser is! EmailLoggedUser && currentUser is! GoogleLoggedUser && currentUser is! AppleLoggedUser) {
      return null;
    }
    if ((currentUser is EmailLoggedUser && !currentUser.emailVerified) ||
        (currentUser is GoogleLoggedUser && !currentUser.emailVerified) ||
        (currentUser is AppleLoggedUser && !currentUser.emailVerified)) {
      return FAuthenticationRoutes.verifyEmail;
    }
    final UserService userService = getIt<UserService>();
    final Either<HttpError, Profile> result = await userService.getProfile();
    return result.fold(
      (HttpError error) {
        if (error is NotFoundError) {
          return onboardingRoute;
        }
        //Redirect to Generic Error Screen
        throw Exception(error.message);
      },
      (Profile details) => null,
    );
  }
}
