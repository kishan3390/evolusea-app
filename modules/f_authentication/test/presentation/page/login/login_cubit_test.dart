import 'package:bloc_test/bloc_test.dart';
import 'package:core/utils/error_handling.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_firebase_authentication/domain/auth/model/account.dart';
import 'package:d_firebase_authentication/domain/auth/model/email_password_credentials.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/email_and_password_sign_in_error.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user_session.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/login_by_email_use_case.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart';
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart';
import 'package:d_firebase_notifications/utils/error/push_notification_error.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:d_payments/utils/payment_errors.dart';
import 'package:f_authentication/presentation/page/login/cubit/login_cubit.dart';
import 'package:f_authentication/presentation/page/login/cubit/login_presentation_event.dart';
import 'package:f_authentication/presentation/page/login/cubit/login_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'login_cubit_test.mocks.dart';

@GenerateMocks(<Type>[AuthService, TokenStorageService, AnalyticsService, PushNotificationsService, PaymentService, LogoutUseCase])

void main() {
  late AuthService authService;
  late TokenStorageService tokenStorageService;
  late AnalyticsService analyticsService;
  late PushNotificationsService pushNotificationsService;
  late LoginByEmailUseCase loginByEmailUseCase;
  late PaymentService paymentService;
  late LogoutUseCase logoutUseCase;

  late LoginCubit cubit;

  const EmailPasswordCredentials emailPasswordCredentials = EmailPasswordCredentials(
    email: 'email',
    password: 'password',
  );

  final LoggedUserSession userSession = LoggedUserSession(
    email: 'email',
    id: 'id',
    token: 'token',
    tokenExpirationTime: DateTime(2025, 1, 1, 15),
    isEmailVerified: true,
    isNewUser: false,
  );

  const Account account = Account(email: 'email', id: 'id');

  setUp(() {
    authService = MockAuthService();
    tokenStorageService = MockTokenStorageService();
    analyticsService = MockAnalyticsService();
    pushNotificationsService = MockPushNotificationsService();
    paymentService = MockPaymentService();
    logoutUseCase = MockLogoutUseCase();
    loginByEmailUseCase = LoginByEmailUseCase(
      authService,
      tokenStorageService,
      pushNotificationsService,
      paymentService,
    );

    cubit = LoginCubit(loginByEmailUseCase, analyticsService, logoutUseCase);

    when(
      pushNotificationsService.registerNewToken(),
    ).thenAnswer((_) async => const Success<PushNotificationError, void>(null));
    when(authService.accountSync()).thenAnswer((_) async => const Success<HttpError, Account>(account));
    when(
      paymentService.initialize(useTestStore: false),
    ).thenAnswer((_) async => const Success<PaymentError, void>(null));
    when(
      paymentService.setUserIdentifier(userSession.id),
    ).thenAnswer((_) async => const Success<PaymentError, void>(null));
    when(logoutUseCase()).thenAnswer((_) async => const Success<GenericError, void>(null));
  });

  test('has initial state', () {
    expect(cubit.state, const LoginStateInitial());
  });

  group('loginByEmail', () {
    blocTest<LoginCubit, LoginState>(
      'emits Loading state',
      build: () => cubit,
      setUp: () {
        when(
          authService.logInByEmail(emailPasswordCredentials),
        ).thenAnswer((_) async => Success<EmailAndPasswordAuthenticationError, LoggedUserSession>(userSession));
        when(
          tokenStorageService.saveToken(userSession.token, userSession.tokenExpirationTime),
        ).thenAnswer((_) async => const Success<PlatformError, void>(null));
      },
      act: (_) => cubit.loginByEmail(emailPasswordCredentials),
      expect: () => <LoginState>[const LoginStateLoading()],
      verify: (_) {
        verify(authService.logInByEmail(emailPasswordCredentials)).called(1);
        verify(tokenStorageService.saveToken(userSession.token, userSession.tokenExpirationTime)).called(1);
      },
    );

    test('emits LoginSuccess on successful login', () {
      when(
        authService.logInByEmail(emailPasswordCredentials),
      ).thenAnswer((_) async => Success<EmailAndPasswordAuthenticationError, LoggedUserSession>(userSession));
      when(
        tokenStorageService.saveToken(userSession.token, userSession.tokenExpirationTime),
      ).thenAnswer((_) async => const Success<PlatformError, void>(null));

      expect(
        cubit.presentation,
        emits(isA<LoginSuccess>()),
      );

      cubit.loginByEmail(emailPasswordCredentials);
    });

    blocTest<LoginCubit, LoginState>(
      'emits [Loading, Initial] states on failure',
      build: () => cubit,
      setUp: () {
        when(authService.logInByEmail(emailPasswordCredentials)).thenAnswer(
          (_) async => const Failure<EmailAndPasswordAuthenticationError, LoggedUserSession>(WrongPassword()),
        );
        when(
          tokenStorageService.saveToken(userSession.token, userSession.tokenExpirationTime),
        ).thenAnswer((_) async => const Failure<PlatformError, void>(PlatformError(message: 'Error saving token')));
      },
      act: (_) => cubit.loginByEmail(emailPasswordCredentials),
      expect: () => <LoginState>[const LoginStateLoading(), const LoginStateInitial()],
    );

    test('emits LoginFailure on failure', () {
      when(
        authService.logInByEmail(emailPasswordCredentials),
      ).thenAnswer((_) async => const Failure<EmailAndPasswordAuthenticationError, LoggedUserSession>(WrongPassword()));
      when(
        tokenStorageService.saveToken(userSession.token, userSession.tokenExpirationTime),
      ).thenAnswer((_) async => const Failure<PlatformError, void>(PlatformError(message: 'Error saving token')));

      expect(
        cubit.presentation,
        emits(isA<LoginFailure>()),
      );

      cubit.loginByEmail(emailPasswordCredentials);
    });
  });
}
