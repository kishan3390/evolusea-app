import 'package:core/routing/utils/route_definition.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:f_paths/presentation/pages/add_new_note_page/add_new_path_page.dart';
import 'package:f_paths/presentation/pages/path_details_page/path_details_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FPathsRoutes {
  static const RouteDefinition addNewPath = RouteDefinition(
    path: '/add-new-path',
    name: 'f_paths_add_new_path',
  );

  static const RouteDefinition pathDetails = RouteDefinition(
    path: '/path-details/:pathId',
    name: 'f_paths_path_details',
  );

  static const RouteDefinition paywall = RouteDefinition(
    path: '/paywall',
    name: 'f_paths_paywall',
  );

  static List<GoRoute> getSubtree() => <GoRoute>[
    GoRoute(
      path: addNewPath.path,
      name: addNewPath.name,
      builder: (BuildContext context, GoRouterState state) => AddNewPathPage(
        path: state.extra as UserPath?,
        popToRouteName: state.uri.queryParameters['popToRouteName'],
      ),
    ),
    GoRoute(
      path: pathDetails.path,
      name: pathDetails.name,
      builder: (BuildContext context, GoRouterState state) => PathDetailsPage(
        pathId: state.pathParameters['pathId']!,
        popToRouteNameAfterEdit: state.uri.queryParameters['popToRouteNameAfterEdit'],
      ),
    ),
  ];
}
