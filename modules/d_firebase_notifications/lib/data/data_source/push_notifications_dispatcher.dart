import 'dart:async';

import 'package:d_firebase_notifications/domain/model/notification_interaction_result/push_notification_interaction_result.dart';
import 'package:d_firebase_notifications/domain/model/silent_notification/silent_push_notification.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class PushNotificationsDispatcher {
  final StreamController<PushNotificationInteractionResult> _notificationInteractionStreamController =
      StreamController<PushNotificationInteractionResult>();
  final StreamController<SilentPushNotification> _silentNotificationStreamController =
      StreamController<SilentPushNotification>();

  @disposeMethod
  void dispose() {
    _notificationInteractionStreamController.close();
    _silentNotificationStreamController.close();
  }

  Stream<PushNotificationInteractionResult> get notificationInteractionStream =>
      _notificationInteractionStreamController.stream;

  Stream<SilentPushNotification> get silentNotificationStream => _silentNotificationStreamController.stream;

  void dispatchSilentNotification(RemoteMessage message) =>
      _silentNotificationStreamController.add(SilentPushNotification.fromRemoteMessage(message));

  void dispatchNotificationInteraction(RemoteMessage message) =>
      _notificationInteractionStreamController.add(PushNotificationInteractionResult.fromRemoteMessage(message));
}
