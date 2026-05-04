import 'package:d_firebase_notifications/data/model/foreground_push_notification_type.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

part 'basic_push_notification.dart';
part 'navigation_push_notification.dart';

sealed class PushNotificationInteractionResult {
  static PushNotificationInteractionResult fromRemoteMessage(RemoteMessage message) =>
      switch (ForegroundPushNotificationType.getByValue(message.data['type'])) {
            ForegroundPushNotificationType.basicNotification => const BasicPushNotification(),
            ForegroundPushNotificationType.navigationNotification => NavigationPushNotification(
              message.data['path'] as String,
            ),
          }
          as PushNotificationInteractionResult;
}
