import 'dart:async';
import 'dart:io';

import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:core/utils/error_handling/extension/dio_error_extension.dart';
import 'package:d_firebase_notifications/data/data_source/firebase_cloud_messaging_data_source.dart';
import 'package:d_firebase_notifications/data/data_source/local_notifications_data_source.dart';
import 'package:d_firebase_notifications/data/data_source/push_notifications_api_data_source.dart';
import 'package:d_firebase_notifications/data/data_source/push_notifications_dispatcher.dart';
import 'package:d_firebase_notifications/data/model/notification_token_request_dto.dart';
import 'package:d_firebase_notifications/domain/model/notification_interaction_result/push_notification_interaction_result.dart';
import 'package:d_firebase_notifications/domain/model/silent_notification/silent_push_notification.dart';
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart';
import 'package:d_firebase_notifications/utils/error/push_notification_error.dart';
import 'package:dio/dio.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: PushNotificationsService)
class PushNotificationsServiceImpl implements PushNotificationsService {
  final PushNotificationsDispatcher _pushNotificationsDispatcher;
  final PushNotificationsApiDataSource _pushNotificationsApiDataSource;
  final FirebaseCloudMessagingDataSource _firebaseCloudMessagingDataSource;
  final LocalNotificationsDataSource _localNotificationsDataSource;

  const PushNotificationsServiceImpl(
    this._pushNotificationsDispatcher,
    this._pushNotificationsApiDataSource,
    this._firebaseCloudMessagingDataSource,
    this._localNotificationsDataSource,
  );

  @override
  Future<Either<PushNotificationError, void>> init(BackgroundMessageHandler backgroundMessageHandler) async {
    try {
      await _firebaseCloudMessagingDataSource.requestPermission();
      await _firebaseCloudMessagingDataSource.enableForegroundNotificationPresentation();
      await _waitForApnsToken();
      final String? fcmToken = await _firebaseCloudMessagingDataSource.getToken();
      Fimber.i('FCM Token: $fcmToken');
      await _localNotificationsDataSource.init();
      _firebaseCloudMessagingDataSource.foregroundMessageStream.listen((RemoteMessage message) {
        Fimber.i('FCM Foreground Message: ${message.toMap()}');
        if (message.notification == null) {
          _dispatchSilentNotification(message);
        } else {
          /// Displays notification only on Android - iOS will display the notification automatically
          _localNotificationsDataSource.displayNotification(message: message);
        }
      });
      _firebaseCloudMessagingDataSource.registerBackgroundMessageHandler(backgroundMessageHandler);
      _firebaseCloudMessagingDataSource.messageOpenedAppStream.listen((RemoteMessage message) {
        Fimber.i('FCM Message Opened App: ${message.toMap()}');
        _dispatchNotificationInteraction(message);
      });
      final RemoteMessage? fcmInitialMessage = await _firebaseCloudMessagingDataSource.getInitialMessage();
      final RemoteMessage? localInitialMessage = await _localNotificationsDataSource.getInitialMessage();
      final RemoteMessage? initialMessage = fcmInitialMessage ?? localInitialMessage;
      if (initialMessage != null) {
        if (initialMessage.notification == null) {
          _dispatchSilentNotification(initialMessage);
        } else {
          _dispatchNotificationInteraction(initialMessage);
        }
      }
      return const Success<PushNotificationError, void>(null);
    } on FirebaseException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        message: e.message ?? 'Error initializing push notifications',
      );
      return Failure<PushNotificationError, void>(
        PushNotificationFirebaseError(
          FirebaseError(
            message: e.message ?? 'Error initializing push notifications',
          ),
        ),
      );
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        message: e.message ?? 'Error sending FCM token to server',
      );
      return Failure<PushNotificationError, void>(
        PushNotificationHttpError(
          e.handleException,
        ),
      );
    }
  }

  Future<void> _waitForApnsToken() async {
    if (Platform.isIOS) {
      String? apnsToken = await _firebaseCloudMessagingDataSource.getApnsToken();
      while (apnsToken == null) {
        apnsToken = await _firebaseCloudMessagingDataSource.getApnsToken();
      }
    }
  }

  @override
  Future<Either<PushNotificationError, void>> registerNewToken({String? newToken}) async {
    try {
      await _waitForApnsToken();
      final String? token = newToken ?? await _firebaseCloudMessagingDataSource.getToken();
      if (token != null) {
        await _sendTokenToBackEnd(token);
        return const Success<PushNotificationError, void>(null);
      }
      return const Failure<PushNotificationError, void>(
        PushNotificationFirebaseError(
          FirebaseError(
            message: 'FCM token is null',
          ),
        ),
      );
    } on FirebaseException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        message: e.message ?? 'Error registering new FCM token',
      );
      return Failure<PushNotificationError, void>(
        PushNotificationFirebaseError(
          FirebaseError(
            message: e.message ?? 'Error registering new FCM token',
          ),
        ),
      );
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        message: e.message ?? 'Error sending FCM token to server',
      );
      return Failure<PushNotificationError, void>(
        PushNotificationHttpError(
          e.handleException,
        ),
      );
    }
  }

  @override
  Future<Either<PushNotificationError, void>> unregisterToken() async {
    try {
      await _waitForApnsToken();
      final String? token = await _firebaseCloudMessagingDataSource.getToken();
      if (token != null) {
        final NotificationTokenRequestDto dto = NotificationTokenRequestDto(token);
        await _pushNotificationsApiDataSource.unregisterNotificationToken(dto);
        return const Success<PushNotificationError, void>(null);
      }
      return const Failure<PushNotificationError, void>(
        PushNotificationFirebaseError(
          FirebaseError(
            message: 'FCM token is null',
          ),
        ),
      );
    } on FirebaseException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        message: e.message ?? 'Error unregistering FCM token',
      );
      return Failure<PushNotificationError, void>(
        PushNotificationFirebaseError(
          FirebaseError(
            message: e.message ?? 'Error unregistering FCM token',
          ),
        ),
      );
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        message: e.message ?? 'Error unregistering FCM token on server',
      );
      return Failure<PushNotificationError, void>(
        PushNotificationHttpError(
          e.handleException,
        ),
      );
    }
  }

  Future<void> _sendTokenToBackEnd(String token) {
    final NotificationTokenRequestDto dto = NotificationTokenRequestDto(token);
    return _pushNotificationsApiDataSource.registerNotificationToken(dto);
  }

  void _dispatchSilentNotification(RemoteMessage message) =>
      _pushNotificationsDispatcher.dispatchSilentNotification(message);

  void _dispatchNotificationInteraction(RemoteMessage message) =>
      _pushNotificationsDispatcher.dispatchNotificationInteraction(message);

  @override
  Stream<PushNotificationInteractionResult> get notificationInteractionResultStream =>
      _pushNotificationsDispatcher.notificationInteractionStream;

  @override
  Stream<SilentPushNotification> get silentNotificationStream => _pushNotificationsDispatcher.silentNotificationStream;

  @override
  Stream<String> get tokenRefreshStream => _firebaseCloudMessagingDataSource.onTokenRefresh;
}
