import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:core/utils/do_nothing.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:d_firebase_notifications/domain/model/notification_interaction_result/push_notification_interaction_result.dart';
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart';
import 'package:d_firebase_notifications/utils/error/push_notification_error.dart';
import 'package:f_notifications/presentation/push_notifications/push_notifications_handler_cubit.dart';
import 'package:f_notifications/presentation/push_notifications/push_notifications_handler_state.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'push_notifications_handler_cubit_test.mocks.dart';

Future<void> _mockHandler(RemoteMessage message) async => doNothing();

@GenerateMocks(<Type>[
  PushNotificationsService,
  TokenStorageService,
])
void main() {
  late PushNotificationsService pushNotificationsService;
  late TokenStorageService tokenStorageService;

  late PushNotificationsHandlerCubit cubit;

  late StreamController<PushNotificationInteractionResult> notificationInteractionStreamController;
  late StreamController<String> tokenRefreshStreamController;

  setUp(() {
    pushNotificationsService = MockPushNotificationsService();
    tokenStorageService = MockTokenStorageService();

    notificationInteractionStreamController = StreamController<PushNotificationInteractionResult>();
    tokenRefreshStreamController = StreamController<String>();

    cubit = PushNotificationsHandlerCubit(pushNotificationsService, tokenStorageService);

    when(
      pushNotificationsService.notificationInteractionResultStream,
    ).thenAnswer((_) => const Stream<PushNotificationInteractionResult>.empty());
    when(pushNotificationsService.tokenRefreshStream).thenAnswer((_) => const Stream<String>.empty());
    when(
      pushNotificationsService.init(_mockHandler),
    ).thenAnswer((_) async => const Success<PushNotificationError, void>(null));
  });

  tearDown(() {
    notificationInteractionStreamController.close();
    tokenRefreshStreamController.close();
  });

  group('init', () {
    blocTest<PushNotificationsHandlerCubit, PushNotificationsHandlerState>(
      'should initialize PushNotificationsService',
      build: () => cubit,
      act: (_) => cubit.init(_mockHandler),
      expect: () => <PushNotificationsHandlerState>[],
      verify: (_) {
        verify(pushNotificationsService.init(_mockHandler)).called(1);
      },
    );

    blocTest<PushNotificationsHandlerCubit, PushNotificationsHandlerState>(
      'should subscribe to notificationInteractionResultStream',
      build: () => cubit,
      act: (_) => cubit.init(_mockHandler),
      expect: () => <PushNotificationsHandlerState>[],
      verify: (_) {
        verify(pushNotificationsService.notificationInteractionResultStream).called(1);
      },
    );

    blocTest<PushNotificationsHandlerCubit, PushNotificationsHandlerState>(
      'should subscribe to tokenRefreshStream',
      build: () => cubit,
      act: (_) => cubit.init(_mockHandler),
      expect: () => <PushNotificationsHandlerState>[],
      verify: (_) {
        verify(pushNotificationsService.tokenRefreshStream).called(1);
      },
    );

    blocTest<PushNotificationsHandlerCubit, PushNotificationsHandlerState>(
      'should send new token to backend when tokenRefreshStream emits new token and access token is present',
      build: () => cubit,
      setUp: () async {
        when(
          pushNotificationsService.tokenRefreshStream,
        ).thenAnswer((_) => tokenRefreshStreamController.stream);
        when(tokenStorageService.getTokenOrNull()).thenAnswer((_) async => 'accessToken');
        when(pushNotificationsService.registerNewToken(newToken: 'newToken')).thenAnswer(
          (_) async => const Success<PushNotificationError, void>(null),
        );

        await cubit.init(_mockHandler);
      },
      act: (_) => tokenRefreshStreamController.add('newToken'),
      expect: () => <PushNotificationsHandlerState>[],
      verify: (_) {
        verify(tokenStorageService.getTokenOrNull()).called(1);
        verify(pushNotificationsService.registerNewToken(newToken: 'newToken')).called(1);
      },
    );

    blocTest<PushNotificationsHandlerCubit, PushNotificationsHandlerState>(
      'should emit [NotificationsHandlerStateNavigateToHome, NotificationsHandlerStateInitial] when BasicNotification is received',
      build: () => cubit,
      setUp: () async {
        when(
          pushNotificationsService.notificationInteractionResultStream,
        ).thenAnswer((_) => notificationInteractionStreamController.stream);

        await cubit.init(_mockHandler);
      },
      act: (_) => notificationInteractionStreamController.add(const BasicPushNotification()),
      expect: () => <PushNotificationsHandlerState>[
        const PushNotificationsHandlerStateNavigateToHome(),
        const PushNotificationsHandlerStateInitial(),
      ],
    );
  });
}
