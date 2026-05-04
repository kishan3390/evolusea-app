import 'package:core/routing/utils/route_definition.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:f_onboarding/presentation/onboarding/onboarding_page.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class FOnboardingRoutes {
  static const RouteDefinition onboarding = RouteDefinition(
    path: '/onboarding',
    name: 'f_onboarding_onboarding_page',
  );

  static GoRoute getOnboardingRoute({
    required NavigationCallback onOnboardingCompleted,
  }) => GoRoute(
    path: onboarding.path,
    name: onboarding.name,
    builder: (BuildContext context, GoRouterState state) => PersonalDataOnboardingPage(
      onOnboardingCompleted: onOnboardingCompleted,
    ),
  );
}
