import 'package:app/app_modules_config.dart';
import 'package:app/background_message_entry_point.dart';
import 'package:app/generated/l10n.dart';
import 'package:app/presentation/general/app_initialization/app_initialization_cubit.dart';
import 'package:app/presentation/general/app_initialization/app_initialization_state.dart';
import 'package:app/presentation/widgets/debug_menu_overlay.dart';
import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/generated/l10n.dart';
import 'package:core/modular_localizations.dart';
import 'package:core/presentation/language_provider/language_provider.dart';
import 'package:core/utils/do_nothing.dart';
import 'package:core/utils/error_handling.dart';
import 'package:core/utils/get_environment.dart';
import 'package:design_system/presentation/theme_provider/theme_provider.dart';
import 'package:design_system/presentation/widgets/components/dor_error_box.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:design_system/style/app_colors.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/presentation/widgets/session_expiration_checker/session_expiration_checker.dart';
import 'package:f_authentication/routing/routes.dart';
import 'package:f_forced_update/presentation/page/maintenance_mode/cubit/maintenance_mode_cubit.dart';
import 'package:f_forced_update/presentation/page/maintenance_mode/cubit/maintenance_mode_state.dart';
import 'package:f_forced_update/routing/routes.dart';
import 'package:f_home/routing/routes.dart';
import 'package:f_notifications/presentation/push_notifications/push_notifications_handler_cubit.dart';
import 'package:f_notifications/presentation/push_notifications/push_notifications_handler_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:hooked_bloc/hooked_bloc.dart' hide BlocListener;
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

class FlutterStarter extends StatelessWidget {
  final AppModulesConfig modulesConfig;
  final GoRouter router;

  const FlutterStarter({
    required this.modulesConfig,
    required this.router,
    super.key,
  });

  @override
  Widget build(BuildContext context) => HookedBlocConfigProvider(
    injector: () => getIt.get,
    builderCondition: (dynamic state) => state != null,
    listenerCondition: (dynamic state) => state != null,
    child: _globalUnfocusKeyboard(
      context: context,
      child: MultiProvider(
        providers: <ChangeNotifierProvider<ChangeNotifier>>[
          ChangeNotifierProvider<ThemeProvider>.value(
            value: getIt<ThemeProvider>()..init(),
          ),
          ChangeNotifierProvider<LanguageProvider>.value(
            value: getIt<LanguageProvider>()..init(),
          ),
        ],
        child: Consumer2<ThemeProvider, LanguageProvider>(
          builder: (BuildContext context, ThemeProvider theme, LanguageProvider languageProvider, Widget? child) =>
              MaterialApp.router(
                routerConfig: router,
                theme: ThemeData(
                  useMaterial3: true,
                  fontFamily: baseFontFamily,
                  appBarTheme: const AppBarTheme(
                    scrolledUnderElevation: 0,
                  ),
                  extensions: theme.theme,
                  textSelectionTheme: (() {
                    final AppColors appColors = theme.theme.whereType<AppColors>().first;
                    return TextSelectionThemeData(
                      cursorColor: appColors.neutral.shade40,
                      selectionColor: appColors.primary.shade95,
                      selectionHandleColor: appColors.primary.shade20,
                    );
                  })(),
                ),
                themeMode: theme.themeMode,
                localizationsDelegates: <LocalizationsDelegate<dynamic>>[
                  ...ModularLocalizationsDelegate(
                    supportedLocales: languageProvider.supportedLocales,
                    l10nLocalizationsDelegates: modulesConfig.localizationsDelegates,
                  ).delegates,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                locale: languageProvider.language,
                supportedLocales: languageProvider.supportedLocales,
                builder: (BuildContext context, Widget? child) => SessionExpirationChecker(
                  onUnauthenticated: (_) {
                    context.showSnackBar(message: CoreStrings.current.forced_logout_message);
                    router.goNamed(FAuthenticationRoutes.landing.name);
                  },
                  onAuthenticated: (_) => router.goNamed(FHomeRoutes.home.name),
                  child: _InitializationWrapper(
                    child: _AppWrapper(child: child!),
                  ),
                ),
              ),
        ),
      ),
    ),
  );

  Widget _globalUnfocusKeyboard({required BuildContext context, required Widget child}) =>
      GestureDetector(behavior: HitTestBehavior.translucent, onTap: () => _hideKeyboard(context), child: child);

  void _hideKeyboard(BuildContext context) {
    final FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }
}

class _InitializationWrapper extends StatefulWidget {
  final Widget child;

  const _InitializationWrapper({required this.child});

  @override
  State<_InitializationWrapper> createState() => _InitializationWrapperState();
}

class _InitializationWrapperState extends State<_InitializationWrapper> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final AppInitializationCubit cubit = getIt<AppInitializationCubit>();
      if (cubit.state is! AppInitializationStateActivated && cubit.state is! AppInitializationStateLoading) {
        cubit.activate();
      }
    });
  }

  @override
  Widget build(BuildContext context) => BlocProvider<AppInitializationCubit>.value(
    value: getIt<AppInitializationCubit>(),
    child: BlocBuilder<AppInitializationCubit, AppInitializationState>(
      builder: (BuildContext context, AppInitializationState state) => Scaffold(
        body: switch (state) {
          AppInitializationStateLoading() => const DorScaffold(body: Center(child: DorLoader())),
          AppInitializationStateActivated() => widget.child,
          AppInitializationStateError() => DorErrorBox(
            title: state.failure is NoInternetConnectionError
                ? AppStrings.of(context).generic_error_page_internet_connection_message
                : AppStrings.of(context).generic_error_page_message,
            message: state.failure is NoInternetConnectionError
                ? AppStrings.of(context).generic_error_page_internet_connection_subtitle
                : null,
            retryButtonLabel: AppStrings.of(context).generic_error_page_refresh_button_label,
            onRetryPressed: context.read<AppInitializationCubit>().activate,
          ),
          _ => const SizedBox.shrink(),
        },
      ),
    ),
  );
}

class _AppWrapper extends StatefulWidget {
  final Widget child;

  const _AppWrapper({required this.child});

  @override
  State<_AppWrapper> createState() => _AppWrapperState();
}

class _AppWrapperState extends State<_AppWrapper> {
  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: <SingleChildWidget>[
      BlocProvider<MaintenanceModeCubit>.value(value: getIt<MaintenanceModeCubit>()),
      BlocProvider<PushNotificationsHandlerCubit>.value(value: getIt<PushNotificationsHandlerCubit>()),
    ],
    child: MultiBlocListener(
      listeners: <SingleChildWidget>[
        BlocListener<MaintenanceModeCubit, MaintenanceModeState>(
          listener: (BuildContext context, MaintenanceModeState state) => switch (state) {
            MaintenanceModeActiveState() => getIt<GoRouter>().goNamed(FForcedUpdateRoutes.maintenanceMode.name),
            _ => doNothing(),
          },
        ),
        BlocListener<PushNotificationsHandlerCubit, PushNotificationsHandlerState>(
          listener: (BuildContext context, PushNotificationsHandlerState state) => switch (state) {
            PushNotificationsHandlerStateNavigateToHome() => getIt<GoRouter>().goNamed(FHomeRoutes.home.name),
            PushNotificationsHandlerStateNavigateToPath() => _navigateToPath(state.path),
            _ => doNothing(),
          },
        ),
      ],
      child: kReleaseMode && getEnvironment() == prodEnvironmentName
          ? widget.child
          : DebugMenuOverlay(child: widget.child),
    ),
  );

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getIt<MaintenanceModeCubit>().init();
      getIt<PushNotificationsHandlerCubit>().init(handleBackgroundMessage);
    });
    super.initState();
  }

  void _navigateToPath(String path) {
    final GoRouter router = getIt<GoRouter>();
    final Uri uri = Uri.parse(path);
    final bool routeExists = router.routeInformationParser.configuration.findMatch(uri).matches.isNotEmpty;
    if (routeExists) {
      router.go(path);
    } else {
      router.goNamed(FHomeRoutes.home.name);
    }
  }
}
