import 'package:core/routing/utils/route_definition.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:f_vision_boards/presentation/pages/vision_boards_page/vision_boards_page.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/add_new_vision_board_page.dart';
import 'package:f_vision_boards/presentation/pages/vision_board_details_page/vision_board_details_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FVisionBoardsRoutes {
  static const RouteDefinition addNewVisionBoard = RouteDefinition(
    path: '/add-new-vision-board',
    name: 'f_vision_boards_add_new',
  );

  static const RouteDefinition visionBoardDetails = RouteDefinition(
    path: '/vision-boards/:visionBoardId',
    name: 'f_vision_boards_details',
  );

  static const RouteDefinition paywall = RouteDefinition(
    path: '/paywall',
    name: 'f_vision_boards_paywall',
  );

  static GoRoute getAddNewVisionBoardRoute() => GoRoute(
    path: addNewVisionBoard.path,
    name: addNewVisionBoard.name,
    builder: (BuildContext context, GoRouterState state) => AddNewVisionBoardPage(
      visionBoardId: state.uri.queryParameters['visionBoardId'],
    ),
  );

  static GoRoute getVisionBoardDetailsRoute({
    required NavigationCallbackWithParams<String> onNoteTap,
    required NavigationCallbackWithParams<String> onPathTap,
    required NavigationCallbackWithParams<String> onWisdomStoryTap,
    required NavigationCallbackWithParams<String> onVisionBoardEditTap,
  }) => GoRoute(
    path: visionBoardDetails.path,
    name: visionBoardDetails.name,

    builder: (BuildContext context, GoRouterState state) {
      final String visionBoardId = state.pathParameters['visionBoardId']!;
      return VisionBoardDetailsPage(
        visionBoardId: visionBoardId,
        onNoteTap: onNoteTap,
        onPathTap: onPathTap,
        onWisdomStoryTap: onWisdomStoryTap,
        onVisionBoardEditTap: onVisionBoardEditTap,
      );
    },
  );

  static List<RouteBase> getSubtree({
    required String path,
    required String name,
    required NavigationCallback onGoPremiumPressed,
  }) => <RouteBase>[
    GoRoute(
      path: path,
      name: name,
      builder: (BuildContext context, GoRouterState state) => VisionBoardsPage(
        onGoPremiumPressed: onGoPremiumPressed,
        onAddNewVisionBoardPressed: (BuildContext context) => context.pushNamed(addNewVisionBoard.name),
        onVisionBoardTap: (BuildContext context, String visionBoardId) => context.pushNamed(
          visionBoardDetails.name,
          pathParameters: <String, String>{'visionBoardId': visionBoardId},
        ),
      ),
    ),
  ];
}
