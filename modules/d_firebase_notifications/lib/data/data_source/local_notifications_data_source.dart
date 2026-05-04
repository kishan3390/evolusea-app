import 'dart:convert';
import 'dart:io';

import 'package:core/utils/initializable.dart';
import 'package:d_firebase_notifications/data/data_source/push_notifications_dispatcher.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';

const String _kNotificationChannelId = 'evolusea_channel';
const String _kNotificationChannelName = 'Dor Starter';
const String _kNotificationIcon = 'ic_notification';

@injectable
class LocalNotificationsDataSource with AsyncInitializableMixin {
  final FlutterLocalNotificationsPlugin _flutterLocalNotifications;
  final PushNotificationsDispatcher _pushNotificationsDispatcher;

  LocalNotificationsDataSource(
    this._flutterLocalNotifications,
    this._pushNotificationsDispatcher,
  );

  @override
  Future<void> init() async {
    if (!Platform.isAndroid) {
      return;
    }
    await _flutterLocalNotifications.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings(_kNotificationIcon),
      ),
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        final RemoteMessage? message = _getRemoteMessageFromNotificationResponse(response);
        if (message != null) {
          _pushNotificationsDispatcher.dispatchNotificationInteraction(
            RemoteMessage.fromMap(jsonDecode(response.payload!) as Map<String, dynamic>),
          );
        }
      },
    );
    return super.init();
  }

  Future<RemoteMessage?> getInitialMessage() async {
    if (!Platform.isAndroid) {
      return null;
    }
    final NotificationAppLaunchDetails? appLaunchDetails = await _flutterLocalNotifications
        .getNotificationAppLaunchDetails();
    if (appLaunchDetails == null || appLaunchDetails.notificationResponse?.payload == null) {
      return null;
    }
    if (appLaunchDetails.didNotificationLaunchApp) {
      return _getRemoteMessageFromNotificationResponse(appLaunchDetails.notificationResponse!);
    }
    return null;
  }

  Future<void> displayNotification({
    required RemoteMessage message,
  }) async {
    if (!Platform.isAndroid) {
      return;
    }
    final RemoteNotification? notification = message.notification;

    if (notification != null) {
      await _flutterLocalNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            _kNotificationChannelId,
            _kNotificationChannelName,
            priority: Priority.high,
          ),
        ),
        payload: jsonEncode(message.toMap()),
      );
    }
  }

  RemoteMessage? _getRemoteMessageFromNotificationResponse(NotificationResponse response) {
    if (response.payload == null) {
      return null;
    }
    return RemoteMessage.fromMap(jsonDecode(response.payload!) as Map<String, dynamic>);
  }
}
