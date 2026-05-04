import 'package:core/utils/staging_environment.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';

@prod
@staging
@dev
@singleton
class FirebaseCloudMessagingDataSource {
  final FirebaseMessaging _firebaseMessaging;

  const FirebaseCloudMessagingDataSource(this._firebaseMessaging);

  /// Permissions
  Future<NotificationSettings> requestPermission() => _firebaseMessaging.requestPermission();

  Future<void> enableForegroundNotificationPresentation() =>
      _firebaseMessaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

  /// FCM token management
  Future<String?> getToken() => _firebaseMessaging.getToken();

  Future<void> deleteToken() => _firebaseMessaging.deleteToken();

  Stream<String> get onTokenRefresh => _firebaseMessaging.onTokenRefresh;

  /// APNs token management
  Future<String?> getApnsToken() => _firebaseMessaging.getAPNSToken();

  /// Message handling
  Future<RemoteMessage?> getInitialMessage() => _firebaseMessaging.getInitialMessage();

  Stream<RemoteMessage> get foregroundMessageStream => FirebaseMessaging.onMessage;

  Stream<RemoteMessage> get messageOpenedAppStream => FirebaseMessaging.onMessageOpenedApp;

  void registerBackgroundMessageHandler(BackgroundMessageHandler handler) =>
      FirebaseMessaging.onBackgroundMessage(handler);
}
