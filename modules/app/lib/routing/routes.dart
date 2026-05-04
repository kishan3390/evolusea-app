import 'package:app/presentation/page/common/navigation/navigation_shell_page.dart';
import 'package:app/presentation/page/error/generic_error_page.dart';
import 'package:app/presentation/page/journal/journal_page.dart';
import 'package:app/routing/shell_branch_data.dart';
import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/routing/utils/route_definition.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_compass/domain/model/intention.dart';
import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_user/domain/model/profile.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:f_authentication/routing/routes.dart';
import 'package:f_compass/routing/routes.dart';
import 'package:f_compass/presentation/widgets/compass_fab/compass_fab.dart';
import 'package:f_home/routing/routes.dart';
import 'package:f_legal/routing/routes.dart';
import 'package:f_notes/presentation/widgets/notes_tab/notes_tab.dart';
import 'package:f_notifications/routing/routes.dart';
import 'package:f_onboarding/routing/routes.dart';
import 'package:f_paths/presentation/widgets/paths_tab/paths_tab.dart';
import 'package:f_paths/routing/routes.dart';
import 'package:f_payments/routing/routes.dart';
import 'package:f_profile/routing/routes.dart';
import 'package:f_quotes/routing/routes.dart';
import 'package:f_wisdom_stories/routing/routes.dart';
import 'package:f_vision_boards/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:f_notes/routing/routes.dart';

class AppRoutes {
  static const RouteDefinition error = RouteDefinition(
    path: '/error',
    name: 'app_error',
  );

  static const RouteDefinition journal = RouteDefinition(
    path: '/journal',
    name: 'app_journal',
  );

  static const RouteDefinition account = RouteDefinition(
    path: '/account',
    name: 'app_account',
  );

  static const RouteDefinition boards = RouteDefinition(
    path: '/boards',
    name: 'app_boards',
  );

  static List<RouteBase> getSubtree() => <RouteBase>[
    GoRoute(
      path: error.path,
      name: error.name,
      builder: (BuildContext context, GoRouterState state) => GenericErrorPage(
        onLogout: (BuildContext context) => context.goNamed(FAuthenticationRoutes.landing.name),
        onRefresh: (BuildContext context) async {
          final String? locationToRetry = state.uri.queryParameters['locationToRetry'];
          if (locationToRetry != null && locationToRetry.isNotEmpty && locationToRetry != error.path) {
            context.go(locationToRetry);
            return;
          }
          if (getIt<AuthService>().currentUser == null) {
            context.goNamed(FAuthenticationRoutes.landing.name);
            return;
          }
          (await getIt<UserService>().getProfile()).fold(
            (HttpError error) {
              if (error is NotFoundError) {
                context.goNamed(FOnboardingRoutes.onboarding.name);
                return;
              }
              context.goNamed(FAuthenticationRoutes.landing.name);
            },
            (Profile profile) => context.goNamed(FHomeRoutes.home.name),
          );
        },
      ),
    ),
    FOnboardingRoutes.getOnboardingRoute(
      onOnboardingCompleted: (BuildContext context) => context.goNamed(FHomeRoutes.home.name),
    ),
    ...FCompassRoutes.getSubtree(
      path: FHomeRoutes.home.path,
      name: FHomeRoutes.home.name,
      onGoToSelectIntention: (BuildContext context) => context.replaceNamed(FCompassRoutes.selectIntention.name),
      onGoToSelectTopic: (BuildContext context, Intention intention) => context.pushNamed(
        FCompassRoutes.selectTopic.name,
        pathParameters: <String, String>{'intention': intention.name},
      ),
      onGoToChat: (BuildContext context, CompassChat chat) => context.pushNamed(
        FCompassRoutes.chat.name,
        pathParameters: <String, String>{'chatId': chat.id},
      ),
      onGoToAddNewNote: (BuildContext context) => context.pushNamed(
        FNotesRoutes.addNewNote.name,
        queryParameters: <String, String>{'popToRouteName': FCompassRoutes.selectTopic.name},
      ),
      onGoToAddNewPath: (BuildContext context) => context.pushNamed(
        FPathsRoutes.addNewPath.name,
        queryParameters: <String, String>{'popToRouteName': FCompassRoutes.selectTopic.name},
      ),
    ),
    ...FNotesRoutes.getSubtree(),
    ...FPathsRoutes.getSubtree(),
    ...FQuotesRoutes.getSubtree(),
    ...FWisdomStoriesRoutes.getSubtree(),
    FProfileRoutes.getChangeGoalRoute(),
    FProfileRoutes.getChangeCompassPersonalityRoute(),
    FProfileRoutes.getEditPersonalDataRoute(),
    FVisionBoardsRoutes.getAddNewVisionBoardRoute(),
    FVisionBoardsRoutes.getVisionBoardDetailsRoute(
      onNoteTap: (BuildContext context, String noteId) => context.pushNamed(
        FNotesRoutes.noteDetails.name,
        pathParameters: <String, String>{
          'noteId': noteId,
        },
        queryParameters: <String, String?>{
          'popToRouteNameAfterEdit': FVisionBoardsRoutes.visionBoardDetails.name,
        },
      ),
      onPathTap: (BuildContext context, String pathId) => context.pushNamed(
        FPathsRoutes.pathDetails.name,
        pathParameters: <String, String>{
          'pathId': pathId,
        },
        queryParameters: <String, String?>{
          'popToRouteNameAfterEdit': FVisionBoardsRoutes.visionBoardDetails.name,
        },
      ),
      onWisdomStoryTap: (BuildContext context, String storyId) => context.pushNamed(
        FWisdomStoriesRoutes.wisdomStoryDetail.name,
        pathParameters: <String, String>{
          'storyId': storyId,
        },
      ),
      onVisionBoardEditTap: (BuildContext context, String visionBoardId) => context.pushNamed(
        FVisionBoardsRoutes.addNewVisionBoard.name,
        queryParameters: <String, String>{
          'visionBoardId': visionBoardId,
        },
      ),
    ),
    FAuthenticationRoutes.getChangePasswordRoute(
      routeDefinition: FProfileRoutes.changePassword,
      onSuccess: (BuildContext context) => context.pop(),
    ),
    FNotificationsRoutes.getNotificationsCenterRoute(routeDefinition: FProfileRoutes.notificationsCenter),
    FAuthenticationRoutes.getDeleteAccountRoute(routeDefinition: FProfileRoutes.deleteAccount),
    FLegalRoutes.getLicensesRoute(routeDefinition: FProfileRoutes.licenses),
    FLegalRoutes.getTermsAndConditionsRoute(routeDefinition: FProfileRoutes.termsAndConditions),
    FLegalRoutes.getPrivacyPolicyRoute(routeDefinition: FProfileRoutes.privacyPolicy),
    FLegalRoutes.getContactRoute(routeDefinition: FProfileRoutes.contact),
    FPaymentsRoutes.getPaywallRoute(routeDefinition: FProfileRoutes.paywall),
    FPaymentsRoutes.getPaywallRoute(routeDefinition: FHomeRoutes.paywall),
    FPaymentsRoutes.getPaywallRoute(routeDefinition: FNotesRoutes.paywall),
    FPaymentsRoutes.getPaywallRoute(routeDefinition: FPathsRoutes.paywall),
    FPaymentsRoutes.getPaywallRoute(routeDefinition: FVisionBoardsRoutes.paywall),
    StatefulShellRoute(
      navigatorContainerBuilder:
          (
            BuildContext context,
            StatefulNavigationShell navigationShell,
            List<Widget> children,
          ) => NavigationShellPage(
            navigationShell: navigationShell,
            children: children,
          ),
      builder:
          (
            BuildContext context,
            GoRouterState state,
            StatefulNavigationShell navigationShell,
          ) => navigationShell,
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          navigatorKey: ShellBranchData.home.navigatorKey,
          routes: FHomeRoutes.getSubtree(
            fabBuilder: (BuildContext context) => CompassFab(
              onGoToCompass: (BuildContext context) => context.pushNamed(FCompassRoutes.selectIntention.name),
              onGoToActiveChat: (BuildContext context, CompassChat chat) => context.pushNamed(
                FCompassRoutes.chat.name,
                pathParameters: <String, String>{'chatId': chat.id},
              ),
              onGoToPaywall: (BuildContext context) => context.pushNamed(
                FHomeRoutes.paywall.name,
                queryParameters: <String, String>{
                  'sourceScreenName': FHomeRoutes.home.name,
                },
              ),
            ),
            onGoToWisdomStories: (BuildContext context) => context.pushNamed(FWisdomStoriesRoutes.wisdomStories.name),
            onViewAllQuotesPressed: (BuildContext context) => context.pushNamed(FQuotesRoutes.quotesList.name),
            onAddNewNote: (BuildContext context) => context.pushNamed(FNotesRoutes.addNewNote.name),
            onNoteDetailsClicked: (BuildContext context, String noteId) => context.pushNamed(
              FNotesRoutes.noteDetails.name,
              pathParameters: <String, String>{'noteId': noteId},
            ),
            onAddNewPath: (BuildContext context) => context.pushNamed(FPathsRoutes.addNewPath.name),
            onPathDetailsClicked: (BuildContext context, String pathId) => context.pushNamed(
              FPathsRoutes.pathDetails.name,
              pathParameters: <String, String>{'pathId': pathId},
            ),
            onViewAllWisdomStories: (BuildContext context) =>
                context.pushNamed(FWisdomStoriesRoutes.wisdomStories.name),
            onWisdomStoryDetailsClicked: (BuildContext context, String storyId) => context.pushNamed(
              FWisdomStoriesRoutes.wisdomStoryDetail.name,
              pathParameters: <String, String>{'storyId': storyId},
            ),
            onGoPremiumPressed: (BuildContext context) => context.pushNamed(
              FHomeRoutes.paywall.name,
              queryParameters: <String, String>{
                'sourceScreenName': FHomeRoutes.home.name,
              },
            ),
          ),
        ),
        StatefulShellBranch(
          navigatorKey: ShellBranchData.journal.navigatorKey,
          routes: <RouteBase>[
            GoRoute(
              path: journal.path,
              name: journal.name,
              builder: (BuildContext context, GoRouterState state) => JournalPage(
                tabsContent: <Widget>[
                  NotesTab(
                    onAddNewNote: (BuildContext context) => context.pushNamed(FNotesRoutes.addNewNote.name),
                    onNoteDetailsClicked: (BuildContext context, String noteId) => context.pushNamed(
                      FNotesRoutes.noteDetails.name,
                      pathParameters: <String, String>{'noteId': noteId},
                    ),
                    onGoPremiumPressed: (BuildContext context) => context.pushNamed(
                      FNotesRoutes.paywall.name,
                      queryParameters: <String, String>{
                        'sourceScreenName': journal.name,
                      },
                    ),
                  ),
                  PathsTab(
                    onAddNewPath: (BuildContext context) => context.pushNamed(FPathsRoutes.addNewPath.name),
                    onPathDetails: (BuildContext context, String pathId) => context.pushNamed(
                      FPathsRoutes.pathDetails.name,
                      pathParameters: <String, String>{'pathId': pathId},
                    ),
                    onGoPremiumPressed: (BuildContext context) => context.pushNamed(
                      FPathsRoutes.paywall.name,
                      queryParameters: <String, String>{
                        'sourceScreenName': journal.name,
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: ShellBranchData.boards.navigatorKey,
          routes: FVisionBoardsRoutes.getSubtree(
            path: boards.path,
            name: boards.name,
            onGoPremiumPressed: (BuildContext context) => context.pushNamed(
              FVisionBoardsRoutes.paywall.name,
              queryParameters: <String, String>{
                'sourceScreenName': boards.name,
              },
            ),
          ),
        ),
        StatefulShellBranch(
          navigatorKey: ShellBranchData.account.navigatorKey,
          routes: FProfileRoutes.getSubtree(
            name: account.name,
            path: account.path,
            onLoggedOut: (BuildContext context) => context.goNamed(FAuthenticationRoutes.landing.name),
          ),
        ),
      ],
    ),
  ];
}
