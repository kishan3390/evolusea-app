import 'package:core/routing/utils/route_definition.dart';
import 'package:f_notifications/presentation/page/notifications_center/notifications_center_page.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class FNotificationsRoutes {
  static GoRoute getNotificationsCenterRoute({
    required RouteDefinition routeDefinition,
  }) => GoRoute(
    path: routeDefinition.path,
    name: routeDefinition.name,
    builder: (BuildContext context, GoRouterState state) => const NotificationsCenterPage(),
  );
}
