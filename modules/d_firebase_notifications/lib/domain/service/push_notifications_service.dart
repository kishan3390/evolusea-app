import 'package:core/utils/error_handling/either.dart';
import 'package:d_firebase_notifications/domain/model/notification_interaction_result/push_notification_interaction_result.dart';
import 'package:d_firebase_notifications/domain/model/silent_notification/silent_push_notification.dart';
import 'package:d_firebase_notifications/utils/error/push_notification_error.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

abstract class PushNotificationsService {
  Future<Either<PushNotificationError, void>> init(BackgroundMessageHandler backgroundMessageHandler);

  Future<Either<PushNotificationError, void>> registerNewToken({String? newToken});

  Future<Either<PushNotificationError, void>> unregisterToken();

  Stream<PushNotificationInteractionResult> get notificationInteractionResultStream;

  Stream<SilentPushNotification> get silentNotificationStream;

  Stream<String> get tokenRefreshStream;
}
