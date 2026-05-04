import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// This class doesn't use dependency injection on purpose - there might be scenarios, where an error occurs before
/// dependency injection is set up, and we still want to have the error reported properly.
class GenericErrorHandler {
  static String errorHandlerLogTag = 'generic_error_handler';

  final String errorRouteName;
  final WidgetBuilder unknownRouteBuilder;

  @visibleForTesting
  String? currentLocation;

  GenericErrorHandler({required this.errorRouteName, required this.unknownRouteBuilder});

  /// Reports an error to crashlytics without navigating to error page.
  void silentlyReportError(dynamic exception, StackTrace? stack, {String? message, String? tag}) {
    Fimber.log(
      'E',
      message ?? "Silently reporting error.",
      stacktrace: stack,
      ex: exception,
      tag: tag ?? errorHandlerLogTag,
    );
    FirebaseCrashlytics.instance.recordError(exception, stack, reason: message);
  }

  /// Logs a custom message to crashlytics.
  void log(String message) {
    Fimber.log('I', message, tag: errorHandlerLogTag);
    FirebaseCrashlytics.instance.log(message);
  }

  void handleZoneError(Object error, StackTrace stackTrace) {
    Fimber.log('E', 'Zone error.', ex: error, stacktrace: stackTrace, tag: errorHandlerLogTag);
    FirebaseCrashlytics.instance.recordError(error, stackTrace);
    _tryRedirectToErrorPage();
  }

  void handleZoneFlutterError(FlutterErrorDetails flutterError) {
    Fimber.log(
      'E',
      'Flutter error.',
      ex: flutterError.exception,
      stacktrace: flutterError.stack,
      tag: errorHandlerLogTag,
    );
    FirebaseCrashlytics.instance.recordFlutterFatalError(flutterError);
    _tryRedirectToErrorPage();
  }

  Widget handleUnknownRouteError(BuildContext context, Object error, StackTrace stackTrace) {
    Fimber.log('E', 'Unknown route error.', ex: error, stacktrace: stackTrace, tag: errorHandlerLogTag);
    FirebaseCrashlytics.instance.recordError(error, stackTrace);
    return unknownRouteBuilder(context);
  }

  void registerLocation(String location) {
    currentLocation = location;
  }

  void _tryRedirectToErrorPage() {
    try {
      // if (kDebugMode) {
      //   Fimber.log('I', 'Aborting navigation to error page in debug mode.', tag: errorHandlerLogTag);
      //   return;
      // }
      getIt<GoRouter>().goNamed(
        errorRouteName,
        queryParameters: <String, dynamic>{if (currentLocation != null) 'locationToRetry': currentLocation},
      );
    } catch (e, s) {
      Fimber.log(
        'E',
        'Error caught while trying to navigate to error page.',
        ex: e,
        stacktrace: s,
        tag: errorHandlerLogTag,
      );
    }
  }
}
