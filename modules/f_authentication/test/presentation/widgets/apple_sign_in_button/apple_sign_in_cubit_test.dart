import 'package:bloc_test/bloc_test.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:core/utils/error_handling/generic_error.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_firebase_authentication/domain/auth/model/account.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/apple_sign_in_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user_session.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/sign_in_with_apple_use_case.dart';
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/apple_sign_in_button/cubit/apple_sign_in_cubit.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/apple_sign_in_button/cubit/apple_sign_in_state.dart';
import 'package:d_firebase_notifications/utils/error/push_notification_error.dart';
import 'package:d_payments/utils/payment_errors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'apple_sign_in_cubit_test.mocks.dart';

@GenerateMocks(<Type>[
  AuthService,
  TokenStorageService,
  AnalyticsService,
  LogoutUseCase,
  PushNotificationsService,
  PaymentService,
])
void main() {
  late AuthService authService;
  late TokenStorageService tokenStorageService;
  late SignInWithAppleUseCase signInWithAppleUseCase;
  late AnalyticsService analyticsService;
  late LogoutUseCase logoutUseCase;
  late PushNotificationsService pushNotificationsService;
  late PaymentService paymentService;

  late AppleSignInCubit cubit;

  setUp(() {
    authService = MockAuthService();
    tokenStorageService = MockTokenStorageService();
    analyticsService = MockAnalyticsService();
    logoutUseCase = MockLogoutUseCase();
    pushNotificationsService = MockPushNotificationsService();
    paymentService = MockPaymentService();

    signInWithAppleUseCase = SignInWithAppleUseCase(
      authService,
      tokenStorageService,
      paymentService,
      pushNotificationsService,
    );

    cubit = AppleSignInCubit(signInWithAppleUseCase, analyticsService, logoutUseCase);
  });

  final LoggedUserSession userSession = LoggedUserSession(
    id: 'id',
    email: 'email',
    isEmailVerified: true,
    token: 'token',
    tokenExpirationTime: DateTime(2025),
    isNewUser: false,
  );

  const Account account = Account(email: 'email', id: 'id');

  test('has initial state', () {
    expect(cubit.state, const AppleSignInInitial());
  });

  group('signIn', () {
    blocTest<AppleSignInCubit, AppleSignInState>(
      'emits AppleSignInSuccess on successful sign in',
      build: () => cubit,
      setUp: () {
        when(
          authService.signInWithApple(),
        ).thenAnswer((_) async => Success<AppleSignInError, LoggedUserSession>(userSession));
        when(
          tokenStorageService.saveToken(userSession.token, userSession.tokenExpirationTime),
        ).thenAnswer((_) async => const Success<PlatformError, void>(null));
        when(
          authService.accountSync(),
        ).thenAnswer((_) async => const Success<HttpError, Account>(account));
        when(
          paymentService.setUserIdentifier(account.id),
        ).thenAnswer((_) async => const Success<PaymentError, void>(null));
        when(
          pushNotificationsService.registerNewToken(),
        ).thenAnswer((_) async => const Success<PushNotificationError, void>(null));
      },
      act: (_) => cubit.signIn(),
      expect: () => <AppleSignInState>[const AppleSignInSuccess()],
    );

    blocTest<AppleSignInCubit, AppleSignInState>(
      'emits AppleSignInSuccess on successful sign in',
      build: () => cubit,
      setUp: () {
        when(
          authService.signInWithApple(),
        ).thenAnswer((_) async => Success<AppleSignInError, LoggedUserSession>(userSession.copyWith(isNewUser: true)));
        when(
          tokenStorageService.saveToken(userSession.token, userSession.tokenExpirationTime),
        ).thenAnswer((_) async => const Success<PlatformError, void>(null));
        when(
          authService.accountSync(),
        ).thenAnswer((_) async => const Success<HttpError, Account>(account));
        when(
          paymentService.setUserIdentifier(account.id),
        ).thenAnswer((_) async => const Success<PaymentError, void>(null));
        when(
          pushNotificationsService.registerNewToken(),
        ).thenAnswer((_) async => const Success<PushNotificationError, void>(null));
      },
      act: (_) => cubit.signIn(),
      expect: () => <AppleSignInState>[const AppleSignInNewUser()],
    );

    blocTest<AppleSignInCubit, AppleSignInState>(
      'emits nothing if sign in is canceled',
      build: () => cubit,
      setUp: () {
        when(
          authService.signInWithApple(),
        ).thenAnswer((_) async => const Failure<AppleSignInError, LoggedUserSession>(AppleSignInCanceled()));
      },
      act: (_) => cubit.signIn(),
      expect: () => <AppleSignInState>[],
    );

    blocTest<AppleSignInCubit, AppleSignInState>(
      'emits AppleSignInError if sign in fails',
      build: () => cubit,
      setUp: () {
        when(
          authService.signInWithApple(),
        ).thenAnswer((_) async => const Failure<AppleSignInError, LoggedUserSession>(AppleSignInUserDisabled()));
        when(
          logoutUseCase(),
        ).thenAnswer((_) async => const Success<GenericError, void>(null));
      },
      act: (_) => cubit.signIn(),
      expect: () => <AppleSignInState>[const AppleSignInFailure(), const AppleSignInInitial()],
    );
  });
}
