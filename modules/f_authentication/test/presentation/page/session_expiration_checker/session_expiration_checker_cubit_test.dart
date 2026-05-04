import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:core/domain/enums/belief_system.dart';
import 'package:core/domain/enums/country_code.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart';
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart';
import 'package:d_firebase_notifications/utils/error/push_notification_error.dart';
import 'package:d_user/domain/model/profile.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:f_authentication/presentation/widgets/session_expiration_checker/cubit/session_expiration_checker_cubit.dart';
import 'package:f_authentication/presentation/widgets/session_expiration_checker/cubit/session_expiration_checker_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'session_expiration_checker_cubit_test.mocks.dart';
import 'package:d_payments/utils/payment_errors.dart';

@GenerateMocks(<Type>[
  AuthService,
  TokenStorageService,
  UserService,
  PushNotificationsService,
  PaymentService,
  GenericErrorHandler,
])
void main() {
  late AuthService authService;
  late TokenStorageService tokenStorageService;
  late UserService userService;
  late PushNotificationsService pushNotificationsService;
  late PaymentService paymentService;
  late GenericErrorHandler genericErrorHandler;

  late LogoutUseCase logoutUseCase;
  late SessionExpirationCheckerCubit cubit;

  final StreamController<SessionExpiredEvent> streamController = StreamController<SessionExpiredEvent>.broadcast();

  const EmailLoggedUser loggedUser = EmailLoggedUser(id: 'id', email: 'email', emailVerified: true, isNewUser: false);

  final Profile profile = Profile(
    id: 'id',
    accountId: 'accountId',
    username: 'username',
    countryCode: CountryCode.thailand,
    belief: BeliefSystem.thaiBuddhism,
    biography: 'biography',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
    isPremium: false,
  );

  setUp(() {
    authService = MockAuthService();
    tokenStorageService = MockTokenStorageService();
    userService = MockUserService();
    pushNotificationsService = MockPushNotificationsService();
    paymentService = MockPaymentService();
    genericErrorHandler = MockGenericErrorHandler();

    logoutUseCase = LogoutUseCase(
      authService,
      tokenStorageService,
      userService,
      pushNotificationsService,
      paymentService,
      genericErrorHandler,
    );
    cubit = SessionExpirationCheckerCubit(logoutUseCase, authService, paymentService, userService);

    when(tokenStorageService.getTokenOrNull()).thenAnswer((_) async => 'token');
    when(
      pushNotificationsService.unregisterToken(),
    ).thenAnswer((_) async => const Success<PushNotificationError, void>(null));
    when(
      paymentService.setUserIdentifier(loggedUser.id),
    ).thenAnswer((_) async => const Success<PaymentError, void>(null));
    when(paymentService.clearUserIdentifier()).thenAnswer((_) async => const Success<PaymentError, void>(null));
  });

  tearDownAll(streamController.close);

  test('has initial state', () {
    expect(cubit.state, const SessionExpirationCheckerIdleState());
  });

  group('init', () {
    test('should listen to sessionExpiredStream', () async {
      when(userService.getProfile()).thenAnswer((_) async => Success<HttpError, Profile>(profile));
      when(
        paymentService.setUserIdentifier(profile.accountId),
      ).thenAnswer((_) async => const Success<PaymentError, void>(null));
      when(authService.currentUser).thenAnswer((_) => loggedUser);
      when(authService.sessionExpiredStream).thenAnswer((_) => const Stream<SessionExpiredEvent>.empty());
      await cubit.init();
      verify(authService.sessionExpiredStream).called(1);
    });

    test('should logout when SessionExpiredEvent.sessionExpired is emitted', () async {
      when(userService.getProfile()).thenAnswer((_) async => Success<HttpError, Profile>(profile));
      when(paymentService.setUserIdentifier(profile.accountId)).thenAnswer((_) async => const Success<PaymentError, void>(null));
      when(authService.sessionExpiredStream).thenAnswer((_) => streamController.stream);
      when(authService.logout()).thenAnswer((_) async => const Success<FirebaseError, void>(null));
      when(authService.currentUser).thenAnswer((_) => loggedUser);
      when(tokenStorageService.deleteToken()).thenAnswer((_) async {});

      await cubit.init();

      expect(streamController.stream, emits(SessionExpiredEvent.sessionExpired));
      streamController.add(SessionExpiredEvent.sessionExpired);

      await cubit.stream.first;

      verify(authService.logout()).called(1);
      verify(tokenStorageService.deleteToken()).called(1);
    });

    test('should logout when currentUser is null', () async {
      when(authService.sessionExpiredStream).thenAnswer((_) => streamController.stream);
      when(authService.logout()).thenAnswer((_) async => const Success<FirebaseError, void>(null));
      when(authService.currentUser).thenAnswer((_) => null);
      when(tokenStorageService.deleteToken()).thenAnswer((_) async {});

      expect(cubit.stream, emits(const SessionExpirationCheckerUnauthenticatedState()));

      await cubit.init();

      verify(authService.logout()).called(1);
      verify(tokenStorageService.deleteToken()).called(1);
    });
  });

  group('logout', () {
    blocTest<SessionExpirationCheckerCubit, SessionExpirationCheckerState>(
      'should emit SessionExpirationCheckerLogoutState',
      build: () => cubit,
      setUp: () {
        when(authService.logout()).thenAnswer((_) async => const Success<FirebaseError, void>(null));
      },
      act: (_) => cubit.logout(),
      expect: () => const <SessionExpirationCheckerUnauthenticatedState>[
        SessionExpirationCheckerUnauthenticatedState(),
      ],
    );
  });
}
