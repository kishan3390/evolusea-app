import 'package:bloc_test/bloc_test.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_firebase_authentication/domain/auth/model/account.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/google_sign_in_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user_session.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/sign_in_with_google_use_case.dart';
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart';
import 'package:d_firebase_notifications/utils/error/push_notification_error.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:d_payments/utils/payment_errors.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/google_sign_in_button/cubit/google_sign_in_cubit.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/google_sign_in_button/cubit/google_sign_in_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'google_sign_in_cubit_test.mocks.dart';

@GenerateMocks(<Type>[AuthService, TokenStorageService, AnalyticsService, PushNotificationsService, PaymentService, LogoutUseCase])
void main() {
  late AuthService authService;
  late TokenStorageService tokenStorageService;
  late PushNotificationsService pushNotificationsService;
  late PaymentService paymentService;
  late SignInWithGoogleUseCase signInWithGoogleUseCase;
  late AnalyticsService analyticsService;
  late LogoutUseCase logoutUseCase;

  late GoogleSignInCubit cubit;

  setUp(() {
    authService = MockAuthService();
    tokenStorageService = MockTokenStorageService();
    analyticsService = MockAnalyticsService();
    pushNotificationsService = MockPushNotificationsService();
    paymentService = MockPaymentService();
    logoutUseCase = MockLogoutUseCase();

    signInWithGoogleUseCase = SignInWithGoogleUseCase(authService, tokenStorageService, paymentService, pushNotificationsService);

    cubit = GoogleSignInCubit(signInWithGoogleUseCase, analyticsService, logoutUseCase);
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
    expect(cubit.state, const GoogleSignInInitial());
  });

  group('signIn', () {
    blocTest<GoogleSignInCubit, GoogleSignInState>(
      'emits GoogleSignInSuccess on successful sign in',
      build: () => cubit,
      setUp: () {
        when(
          authService.signInWithGoogle(),
        ).thenAnswer((_) async => Success<GoogleSignInResult, LoggedUserSession>(userSession));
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
      expect: () => <GoogleSignInState>[const GoogleSignInSuccess()],
    );

    blocTest<GoogleSignInCubit, GoogleSignInState>(
      'emits GoogleSignInNewUser on successful sign in for new user',
      build: () => cubit,
      setUp: () {
        when(
          authService.signInWithGoogle(),
        ).thenAnswer((_) async => Success<GoogleSignInResult, LoggedUserSession>(userSession.copyWith(isNewUser: true)));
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
      expect: () => <GoogleSignInState>[const GoogleSignInNewUser()],
    );

    blocTest<GoogleSignInCubit, GoogleSignInState>(
      'emits nothing if sign in is canceled',
      build: () => cubit,
      setUp: () {
        when(
          authService.signInWithGoogle(),
        ).thenAnswer((_) async => const Failure<GoogleSignInResult, LoggedUserSession>(GoogleSignInCanceled()));
      },
      act: (_) => cubit.signIn(),
      expect: () => <GoogleSignInState>[],
    );
  });
}
