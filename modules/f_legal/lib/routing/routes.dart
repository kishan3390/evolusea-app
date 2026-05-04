import 'package:core/routing/utils/route_definition.dart';
import 'package:f_legal/presentation/page/contact/contact_page.dart';
import 'package:f_legal/presentation/page/licenses/licenses_page.dart';
import 'package:f_legal/presentation/page/privacy_policy/privacy_policy_page.dart';
import 'package:f_legal/presentation/page/terms_and_conditions/terms_and_conditions_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

class FLegalRoutes {
  static GoRoute getLicensesRoute({required RouteDefinition routeDefinition}) => GoRoute(
    path: routeDefinition.path,
    name: routeDefinition.name,
    builder: (BuildContext context, GoRouterState state) => const LicensesPage(),
  );

  static GoRoute getTermsAndConditionsRoute({required RouteDefinition routeDefinition}) => GoRoute(
    path: routeDefinition.path,
    name: routeDefinition.name,
    builder: (BuildContext context, GoRouterState state) => const TermsAndConditionsPage(),
  );

  static GoRoute getPrivacyPolicyRoute({required RouteDefinition routeDefinition}) => GoRoute(
    path: routeDefinition.path,
    name: routeDefinition.name,
    builder: (BuildContext context, GoRouterState state) => const PrivacyPolicyPage(),
  );

  static GoRoute getContactRoute({required RouteDefinition routeDefinition}) => GoRoute(
    path: routeDefinition.path,
    name: routeDefinition.name,
    builder: (BuildContext context, GoRouterState state) => const ContactPage(),
  );
}
