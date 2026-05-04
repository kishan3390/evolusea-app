import 'package:app/app_module.dart';
import 'package:app/routing/routes.dart';
import 'package:core/core_module.dart';
import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/dependency_injection/modules/dio_module.dart';
import 'package:core/module/module_manifest.dart';
import 'package:core/module/modules_config.dart';
import 'package:core/routing/utils/route_definition.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/get_environment.dart';
import 'package:d_firebase_analytics/d_firebase_analytics.dart';
import 'package:d_firebase_authentication/d_firebase_authentication_module.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_notifications/d_firebase_notifications.dart';
import 'package:d_in_app_notifications/d_in_app_notifications.dart';
import 'package:d_user/d_user_module.dart';
import 'package:d_user/domain/model/profile.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:d_wisdom_stories/d_wisdom_stories_module.dart';
import 'package:design_system/design_system_module.dart';
import 'package:dio/dio.dart';
import 'package:f_compass/f_compass_module.dart';
import 'package:f_authentication/f_authentication_module.dart';
import 'package:f_authentication/routing/routes.dart';
import 'package:f_debug_menu/f_debug_menu_module.dart';
import 'package:f_forced_update/f_forced_update_module.dart';
import 'package:f_forced_update/routing/routes.dart';
import 'package:f_home/f_home_module.dart';
import 'package:f_home/routing/routes.dart';
import 'package:f_legal/f_legal_module.dart';
import 'package:f_legal/routing/routes.dart';
import 'package:f_notifications/f_notifications_module.dart';
import 'package:f_onboarding/routing/routes.dart';
import 'package:f_profile/f_profile_module.dart';
import 'package:f_onboarding/f_onboarding_module.dart';
import 'package:f_wisdom_stories/f_wisdom_stories_module.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:d_compass/d_compass_module.dart';
import 'package:f_notes/f_notes_module.dart';
import 'package:d_notes/d_notes_module.dart';
import 'package:d_quotes/d_quotes_module.dart';
import 'package:d_paths/d_paths_module.dart';
import 'package:f_paths/f_paths_module.dart';
import 'package:f_quotes/f_quotes_module.dart';
import 'package:d_payments/d_payments_module.dart';
import 'package:f_payments/f_payments_module.dart';
import 'package:f_vision_boards/f_vision_boards_module.dart';
import 'package:d_vision_boards/d_vision_boards_module.dart';

@Singleton(as: ModulesConfig)
class AppModulesConfig extends ModulesConfig {
  AppModulesConfig()
    : super(<ModuleManifest>[
        const CoreModule(),
        const DesignSystemModule(),
        const DPaymentsModule(),
        const AppModule(),
        const DFirebaseAnalyticsModule(),
        const DFirebaseNotificationsModule(),
        const DFirebaseAuthenticationModule(),
        const DUserModule(),
        const DInAppNotificationsModule(),
        const FAuthenticationModule(
          onboardingRoute: FOnboardingRoutes.onboarding,
          maintenanceModeRoute: FForcedUpdateRoutes.maintenanceMode,
          forcedUpdateRoute: FForcedUpdateRoutes.forcedUpdate,
        ),
        const FForcedUpdateModule(),
        const FNotificationsModule(),
        const FProfileModule(),
        const FLegalModule(),
        const FDebugMenuModule(),
        const FHomeModule(),
        const DCompassModule(),
        const FCompassModule(),
        const FOnboardingModule(),
        const FNotesModule(),
        const DNotesModule(),
        const DQuotesModule(),
        const FQuotesModule(),
        const DPathsModule(),
        const FPathsModule(),
        const DWisdomStoriesModule(),
        const FWisdomStoriesModule(),
        const FPaymentsModule(),
        const FVisionBoardsModule(),
        const DVisionBoardsModule(),
      ]);

  Future<void> initModules() async {
    final GetItHelper getItHelper = GetItHelper(getIt, Environment.prod);
    final List<Interceptor> interceptors = <Interceptor>[];

    for (final ModuleManifest manifest in modules) {
      await manifest.dependencyInjectionModule.init(getItHelper);
      interceptors.addAll(manifest.interceptors);
    }
    // Register Dio interceptors after all modules are initialized
    registerInterceptors(
      getIt: getIt,
      environment: getEnvironment(),
      interceptors: interceptors,
    );
  }

  @override
  List<RouteBase> get routes => <RouteBase>[
    ...AppRoutes.getSubtree(),
    ...FForcedUpdateRoutes.getSubtree(
      onUpdatedVersion: (BuildContext context) => context.goNamed(FHomeRoutes.home.name),
      onMaintenanceModeNotActive: (BuildContext context) async {
        if (getIt<AuthService>().currentUser == null) {
          context.goNamed(FAuthenticationRoutes.landing.name);
          return;
        } else {
          (await getIt<UserService>().getProfile()).fold(
            (HttpError error) {
              if (error is NotFoundError) {
                context.goNamed(FOnboardingRoutes.onboarding.name);
                return;
              }
              context.goNamed(FAuthenticationRoutes.landing.name);
            },
            (Profile profile) => context.goNamed(FHomeRoutes.home.name),
          );
        }
      },
    ),
    ...FAuthenticationRoutes.getSubtree(
      onLoginSuccess: (BuildContext context) => context.goNamed(FHomeRoutes.home.name),
      onRegisterSuccess: (BuildContext context) => context.goNamed(FHomeRoutes.home.name),
      termsAndConditionsRouteBuilder: (RouteDefinition routeDefinition) =>
          FLegalRoutes.getTermsAndConditionsRoute(routeDefinition: routeDefinition),
      privacyPolicyRouteBuilder: (RouteDefinition routeDefinition) =>
          FLegalRoutes.getPrivacyPolicyRoute(routeDefinition: routeDefinition),
    ),
  ];

  @override
  RouteDefinition get defaultRoute => FAuthenticationRoutes.landing;
}
