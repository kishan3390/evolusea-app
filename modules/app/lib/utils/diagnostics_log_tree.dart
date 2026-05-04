import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:dio/dio.dart';
import 'package:fimber_io/fimber_io.dart';

/// A custom log tree for diagnostics, integrating with [GenericErrorHandler].
class DiagnosticsLogTree extends LogTree {
  @override
  List<String> getLevels() => CustomFormatTree.defaultLevels;

  /// Logs a message or exception.
  ///
  /// If [ex] is an ignorable error, the log is skipped.
  /// Otherwise, logs the exception or captures the message.
  @override
  void log(String level, String message, {String? tag, dynamic ex, StackTrace? stacktrace}) {
    if (_isIgnorableError(level, ex, tag)) {
      return;
    }

    ex != null
        ? _logException(
            message,
            ex: ex,
            stacktrace: stacktrace,
          )
        : _captureMessage(
            level,
            message,
          );
  }
}

/// Reports an exception to the [GenericErrorHandler] silently.
///
/// [message] is an optional message to include.
/// [ex] is the exception to report.
/// [stacktrace] is the associated stack trace.
void _logException(String message, {dynamic ex, StackTrace? stacktrace}) =>
    getIt<GenericErrorHandler>().silentlyReportError(
      ex,
      stacktrace,
      message: message,
    );

/// Captures a log message using [GenericErrorHandler].
///
/// [level] is the log level.
/// [message] is the log message.
void _captureMessage(String level, String message) => getIt<GenericErrorHandler>().log('[$level] $message');

/// Checks if an error should be ignored during logging.
///
/// Returns `true` if the log level is not warning or error,
/// if [ex] is a [DioException] of type `unknown`,
/// or if [ex] is an offline error.
bool _isIgnorableError(String level, dynamic ex, String? tag) =>
    tag == GenericErrorHandler.errorHandlerLogTag ||
    (level != 'W' && level != 'E') ||
    (ex is DioException && ex.type == DioExceptionType.unknown);
