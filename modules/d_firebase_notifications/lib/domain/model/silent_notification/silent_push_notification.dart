import 'package:d_firebase_notifications/data/model/silent_push_notification_type.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

part 'basic_silent_push_notification.dart';

sealed class SilentPushNotification {
  static SilentPushNotification fromRemoteMessage(RemoteMessage message) =>
      switch (SilentPushNotificationType.getByValue(message.data['type'])) {
        SilentPushNotificationType.basic => const BasicSilentPushNotification(),
      };
}
