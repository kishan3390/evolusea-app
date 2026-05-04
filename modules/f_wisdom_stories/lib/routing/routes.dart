import 'package:core/routing/utils/route_definition.dart';
import 'package:f_wisdom_stories/presentation/pages/wisdom_stories/wisdom_stories_page.dart';
import 'package:f_wisdom_stories/presentation/pages/wisdom_stories_detail/wisdom_stories_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FWisdomStoriesRoutes {
  static const RouteDefinition wisdomStories = RouteDefinition(
    path: '/wisdom-stories',
    name: 'f_wisdom_stories_list',
  );

  static const RouteDefinition wisdomStoryDetail = RouteDefinition(
    path: '/wisdom-stories/:storyId',
    name: 'f_wisdom_stories_detail',
  );

  static List<GoRoute> getSubtree() => <GoRoute>[
    GoRoute(
      path: wisdomStories.path,
      name: wisdomStories.name,
      builder: (BuildContext context, GoRouterState state) =>
          WisdomStoriesPage(onWisdomStoryTap: (BuildContext context, String storyId) {
            context.pushNamed(
              wisdomStoryDetail.name,
              pathParameters: <String, String>{'storyId': storyId},
            );
          }),
    ),
    GoRoute(
      path: wisdomStoryDetail.path,
      name: wisdomStoryDetail.name,
      builder: (BuildContext context, GoRouterState state) {
        final String storyId = state.pathParameters['storyId']!;
        return WisdomStoriesDetailPage(storyId: storyId);
      },
    ),
  ];
}

