import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:core/utils/error_handling/generic_error.dart';

/// Error that occurs during push notification operations.
///
/// This sealed class represents errors that can occur when working with
/// Firebase Cloud Messaging or HTTP requests related to push notifications.
sealed class PushNotificationError extends GenericError {
  const PushNotificationError();
}

/// Error that occurs when a Firebase operation fails during push notification handling.
class PushNotificationFirebaseError extends PushNotificationError {
  final FirebaseError firebaseError;

  const PushNotificationFirebaseError(this.firebaseError);
}

/// Error that occurs when an HTTP request fails during push notification operations.
class PushNotificationHttpError extends PushNotificationError {
  final HttpError httpError;

  const PushNotificationHttpError(this.httpError);
}
