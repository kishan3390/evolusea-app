import 'package:core/routing/utils/route_definition.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:d_compass/domain/model/intention.dart';
import 'package:f_compass/presentation/page/select_intention/select_intention_page.dart';
import 'package:f_compass/presentation/page/select_topic/select_topic_page.dart';
import 'package:f_compass/presentation/page/chat/chat_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FCompassRoutes {
  static const RouteDefinition selectIntention = RouteDefinition(
    path: '/select-intention',
    name: 'f_compass_select_intention',
  );

  static const RouteDefinition selectTopic = RouteDefinition(
    path: '/select-topic/:intention',
    name: 'f_compass_select_topic',
  );

  static const RouteDefinition chat = RouteDefinition(
    path: '/chat/:chatId',
    name: 'f_compass_chat',
  );

  static String buildSelectTopicPath(Intention intention) => '/select-topic/${intention.name}';

  static List<RouteBase> getSubtree({
    required String path,
    required String name,
    required NavigationCallback onGoToSelectIntention,
    required void Function(BuildContext context, Intention intention) onGoToSelectTopic,
    required void Function(BuildContext context, CompassChat chat) onGoToChat,
    required NavigationCallback onGoToAddNewNote,
    required NavigationCallback onGoToAddNewPath,
  }) => <RouteBase>[
    GoRoute(
      path: selectIntention.path,
      name: selectIntention.name,
      builder: (BuildContext context, GoRouterState state) => SelectIntentionPage(
        onGoToSelectTopic: onGoToSelectTopic,
      ),
    ),
    GoRoute(
      path: selectTopic.path,
      name: selectTopic.name,
      builder: (BuildContext context, GoRouterState state) {
        final String intentionParam = state.pathParameters['intention'] ?? '';
        return SelectTopicPage(
          intentionName: intentionParam,
          onGoToChat: onGoToChat,
          onGoToAddNewNote: onGoToAddNewNote,
          onGoToAddNewPath: onGoToAddNewPath,
        );
      },
    ),
    GoRoute(
      path: chat.path,
      name: chat.name,
      builder: (BuildContext context, GoRouterState state) => ChatPage(
        chatId: state.pathParameters['chatId']!,
      ),
    ),
  ];
}
