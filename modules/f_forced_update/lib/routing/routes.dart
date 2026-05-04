import 'package:core/routing/utils/route_definition.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:f_forced_update/presentation/page/forced_update/forced_update_page.dart';
import 'package:f_forced_update/presentation/page/maintenance_mode/maintenance_mode_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FForcedUpdateRoutes {
  static const RouteDefinition forcedUpdate = RouteDefinition(
    path: '/forced-update',
    name: 'f_forced_update_forced_update',
  );

  static const RouteDefinition maintenanceMode = RouteDefinition(
    path: '/maintenance-mode',
    name: 'f_forced_update_maintenance_mode',
  );

  static List<RouteBase> getSubtree({
    required NavigationCallback onUpdatedVersion,
    required NavigationCallback onMaintenanceModeNotActive,
  }) => <RouteBase>[
    GoRoute(
      path: forcedUpdate.path,
      name: forcedUpdate.name,
      builder: (BuildContext context, GoRouterState state) => ForcedUpdatePage(
        onUpdatedVersion: onUpdatedVersion,
      ),
    ),
    GoRoute(
      path: maintenanceMode.path,
      name: maintenanceMode.name,
      builder: (BuildContext context, GoRouterState state) => MaintenanceModePage(
        onMaintenanceModeNotActive: onMaintenanceModeNotActive,
      ),
    ),
  ];
}
