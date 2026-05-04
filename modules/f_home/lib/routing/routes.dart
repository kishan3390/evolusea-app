import 'package:core/routing/utils/route_definition.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:f_home/presentation/page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FHomeRoutes {
  static const RouteDefinition home = RouteDefinition(
    path: '/home',
    name: 'f_home',
  );

  static const RouteDefinition paywall = RouteDefinition(
    path: '/paywall',
    name: 'f_home_paywall',
  );

  static GoRoute getHomeRoute({
    required WidgetBuilder fabBuilder,
    required NavigationCallback onGoToWisdomStories,
    required NavigationCallback onViewAllQuotesPressed,
    required NavigationCallback onAddNewNote,
    required NavigationCallbackWithParams<String> onNoteDetailsClicked,
    required NavigationCallback onAddNewPath,
    required NavigationCallbackWithParams<String> onPathDetailsClicked,
    required NavigationCallback onViewAllWisdomStories,
    required NavigationCallbackWithParams<String> onWisdomStoryDetailsClicked,
    required NavigationCallback onGoPremiumPressed,
  }) => GoRoute(
    path: home.path,
    name: home.name,
    builder: (BuildContext context, GoRouterState state) => HomePage(
      fabBuilder: fabBuilder,
      onGoToWisdomStories: onGoToWisdomStories,
      onViewAllQuotesPressed: onViewAllQuotesPressed,
      onAddNewNote: onAddNewNote,
      onNoteDetailsClicked: onNoteDetailsClicked,
      onAddNewPath: onAddNewPath,
      onPathDetailsClicked: onPathDetailsClicked,
      onViewAllWisdomStories: onViewAllWisdomStories,
      onWisdomStoryDetailsClicked: onWisdomStoryDetailsClicked,
      onGoPremiumPressed: onGoPremiumPressed,
    ),
  );

  static List<RouteBase> getSubtree({
    required WidgetBuilder fabBuilder,
    required NavigationCallback onGoToWisdomStories,
    required NavigationCallback onViewAllQuotesPressed,
    required NavigationCallback onAddNewNote,
    required NavigationCallbackWithParams<String> onNoteDetailsClicked,
    required NavigationCallback onAddNewPath,
    required NavigationCallbackWithParams<String> onPathDetailsClicked,
    required NavigationCallback onViewAllWisdomStories,
    required NavigationCallbackWithParams<String> onWisdomStoryDetailsClicked,
    required NavigationCallback onGoPremiumPressed,
  }) => <RouteBase>[
    getHomeRoute(
      fabBuilder: fabBuilder,
      onGoToWisdomStories: onGoToWisdomStories,
      onViewAllQuotesPressed: onViewAllQuotesPressed,
      onAddNewNote: onAddNewNote,
      onNoteDetailsClicked: onNoteDetailsClicked,
      onAddNewPath: onAddNewPath,
      onPathDetailsClicked: onPathDetailsClicked,
      onViewAllWisdomStories: onViewAllWisdomStories,
      onWisdomStoryDetailsClicked: onWisdomStoryDetailsClicked,
      onGoPremiumPressed: onGoPremiumPressed,
    ),
  ];
}
