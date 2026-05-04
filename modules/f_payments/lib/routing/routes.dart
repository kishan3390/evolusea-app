import 'package:core/routing/utils/route_definition.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:f_payments/presentation/pages/paywall/paywall_page.dart';

const String sourceScreenNameQueryParameter = 'sourceScreenName';
const String unknownSourceScreenName = 'unknown_source_screen_name';

class FPaymentsRoutes {
  static GoRoute getPaywallRoute({required RouteDefinition routeDefinition}) => GoRoute(
    path: routeDefinition.path,
    name: routeDefinition.name,
    builder: (BuildContext context, GoRouterState state) {
      final String sourceScreenName =
          state.uri.queryParameters[sourceScreenNameQueryParameter] ?? unknownSourceScreenName;
      return PaywallPage(sourceScreenName: sourceScreenName);
    },
  );
}
