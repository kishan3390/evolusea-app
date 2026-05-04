import 'package:core/routing/utils/route_definition.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:f_profile/presentation/page/compass_personality/change_compass_personality_page.dart';
import 'package:f_profile/presentation/page/goal/change_goal_page.dart';
import 'package:f_profile/presentation/page/personal_data/edit_personal_data_page.dart';
import 'package:f_profile/presentation/page/profile/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FProfileRoutes {
  static const RouteDefinition privacyPolicy = RouteDefinition(
    path: '/privacy-policy',
    name: 'f_profile_privacy_policy',
  );

  static const RouteDefinition termsAndConditions = RouteDefinition(
    path: '/terms-and-conditions',
    name: 'f_profile_terms_and_conditions',
  );

  static const RouteDefinition licenses = RouteDefinition(
    path: '/licenses',
    name: 'f_profile_licenses',
  );

  static const RouteDefinition contact = RouteDefinition(
    path: '/contact',
    name: 'f_profile_contact',
  );

  static const RouteDefinition changePassword = RouteDefinition(
    path: '/change-password',
    name: 'f_profile_change_password',
  );

  static const RouteDefinition personalDetails = RouteDefinition(
    path: 'personal-details',
    name: 'f_profile_personal_details',
  );

  static const RouteDefinition changeGoal = RouteDefinition(
    path: '/change-goal',
    name: 'f_profile_change_goal',
  );

  static const RouteDefinition changeCompassPersonality = RouteDefinition(
    path: '/change-compass-personality',
    name: 'f_profile_change_compass_personality',
  );

  static const RouteDefinition editPersonalData = RouteDefinition(
    path: '/edit-personal-data',
    name: 'f_profile_edit_personal_data',
  );

  static const RouteDefinition deleteAccount = RouteDefinition(
    path: '/delete-account',
    name: 'f_profile_delete_account',
  );

  static const RouteDefinition notificationsCenter = RouteDefinition(
    path: '/notifications-center',
    name: 'f_profile_notifications_center',
  );
  static const RouteDefinition paywall = RouteDefinition(
    path: '/paywall',
    name: 'f_profile_paywall',
  );

  static GoRoute getChangeGoalRoute() => GoRoute(
    path: changeGoal.path,
    name: changeGoal.name,
    builder: (BuildContext context, GoRouterState state) => const ChangeGoalPage(),
  );

  static GoRoute getChangeCompassPersonalityRoute() => GoRoute(
    path: changeCompassPersonality.path,
    name: changeCompassPersonality.name,
    builder: (BuildContext context, GoRouterState state) => const ChangeCompassPersonalityPage(),
  );

  static GoRoute getEditPersonalDataRoute() => GoRoute(
    path: editPersonalData.path,
    name: editPersonalData.name,
    builder: (BuildContext context, GoRouterState state) => const EditPersonalDataPage(),
  );

  static List<RouteBase> getSubtree({
    required String path,
    required String name,
    required NavigationCallback onLoggedOut,
  }) => <RouteBase>[
    GoRoute(
      path: path,
      name: name,
      builder: (BuildContext context, GoRouterState state) => ProfilePage(
        onLoggedOut: onLoggedOut,
        onGoToPersonalDetails: (BuildContext context) => context.pushNamed(editPersonalData.name),
        onGoToChangePassword: (BuildContext context) => context.pushNamed(changePassword.name),
        onGoToChangeGoal: (BuildContext context) => context.pushNamed(changeGoal.name),
        onGoToChangeCompassPersonality: (BuildContext context) => context.pushNamed(changeCompassPersonality.name),
        onGoToNotificationsCenter: (BuildContext context) => context.pushNamed(notificationsCenter.name),
        onGoToTermsAndConditions: (BuildContext context) => context.pushNamed(termsAndConditions.name),
        onGoToPrivacyPolicy: (BuildContext context) => context.pushNamed(privacyPolicy.name),
        onGoToDeleteAccount: (BuildContext context) => context.pushNamed(deleteAccount.name),
        onGoToContact: (BuildContext context) => context.pushNamed(contact.name),
        onGoToPaywall: (BuildContext context) => context.pushNamed(
          paywall.name,
          queryParameters: <String, String>{
            'sourceScreenName': name,
          },
        ),
      ),
    ),
  ];
}
