import 'dart:async';

import 'package:app/app_modules_config.dart';
import 'package:app/flutter_starter.dart';
import 'package:app/presentation/general/app_initialization/app_initialization_cubit.dart';
import 'package:app/presentation/page/error/unknown_route_page.dart';
import 'package:app/routing/routes.dart';
import 'package:app/utils/diagnostics_log_tree.dart';
import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/utils/get_environment.dart';
import 'package:core/utils/staging_environment.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:f_debug_menu/presentation/page/debug_menu/views/logs/widgets/buffer_log_tree.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

const List<String> _supportedEnvironments = <String>[Environment.prod, Environment.dev, StagingEnvironment.staging];

Future<void>? main() => runMobileApp(getEnvironment());

Future<void>? runMobileApp(final String environment) {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  final GenericErrorHandler errorHandler = GenericErrorHandler(
    errorRouteName: AppRoutes.error.name,
    unknownRouteBuilder: (BuildContext context) => const UnknownRoutePage(),
  );
  return runZonedGuarded<Future<void>>(() async {
    WidgetsFlutterBinding.ensureInitialized();
    FlutterNativeSplash.preserve(widgetsBinding: WidgetsBinding.instance);

    if (!_supportedEnvironments.contains(environment)) {
      throw ArgumentError('Environment $environment is not supported');
    }

    FlutterError.onError = errorHandler.handleZoneFlutterError;
    PlatformDispatcher.instance.onError = (Object error, StackTrace stackTrace) {
      errorHandler.handleZoneError(error, stackTrace);
      return true;
    };

    await Firebase.initializeApp();
    await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(!(kDebugMode && environment == Environment.prod));
    unawaited(FirebaseAnalytics.instance.logEvent(name: AnalyticsEventTypes.authAppOpened));

    getIt.registerSingleton<GenericErrorHandler>(errorHandler);

    Fimber.plantTree(DiagnosticsLogTree());
    if (kDebugMode) {
      Fimber.plantTree(DebugTree(useColors: true));
      Fimber.plantTree(BufferLogTree());
    }

    final AppModulesConfig appModulesConfig = AppModulesConfig();
    await appModulesConfig.initModules();

    await getIt<AppInitializationCubit>().init();

    final GoRouter router = getIt<GoRouter>();
    runApp(
      FlutterStarter(
        modulesConfig: appModulesConfig,
        router: router,
      ),
    );
  }, errorHandler.handleZoneError);
}
