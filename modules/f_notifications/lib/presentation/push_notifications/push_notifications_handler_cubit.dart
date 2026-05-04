import 'dart:async';

import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:d_firebase_notifications/domain/model/notification_interaction_result/push_notification_interaction_result.dart';
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart';
import 'package:f_notifications/presentation/push_notifications/push_notifications_handler_state.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';

@singleton
class PushNotificationsHandlerCubit extends DorCubit<PushNotificationsHandlerState> {
  final PushNotificationsService _pushNotificationsService;
  final TokenStorageService _tokenStorageService;

  StreamSubscription<PushNotificationInteractionResult>? _notificationInteractionSubscription;
  StreamSubscription<String>? _tokenRefreshSubscription;

  PushNotificationsHandlerCubit(
    this._pushNotificationsService,
    this._tokenStorageService,
  ) : super(const PushNotificationsHandlerStateInitial());

  Future<void> init(BackgroundMessageHandler backgroundMessageHandler) async {
    await _pushNotificationsService.init(backgroundMessageHandler);
    _tokenRefreshSubscription ??= _pushNotificationsService.tokenRefreshStream.listen(_handleNewToken);
    _notificationInteractionSubscription ??= _pushNotificationsService.notificationInteractionResultStream.listen(
      _handleNotificationInteractionEvent,
    );
  }

  Future<void> _handleNotificationInteractionEvent(PushNotificationInteractionResult result) async {
    emit(
      switch (result) {
        BasicPushNotification() => const PushNotificationsHandlerStateNavigateToHome(),
        NavigationPushNotification() => PushNotificationsHandlerStateNavigateToPath(result.path),
      },
    );
    emit(const PushNotificationsHandlerStateInitial());
  }

  Future<void> _handleNewToken(String newToken) async {
    final String? accessToken = await _tokenStorageService.getTokenOrNull();
    if (accessToken != null) {
      await _pushNotificationsService.registerNewToken(newToken: newToken);
    }
  }

  @override
  Future<void> close() async {
    await _notificationInteractionSubscription?.cancel();
    await _tokenRefreshSubscription?.cancel();
    await super.close();
  }
}
