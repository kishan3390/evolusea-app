import 'package:bloc_test/bloc_test.dart';
import 'package:core/domain/general/service/general_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_firebase_authentication/data/auth/data_source/resend_email_time_data_source.dart';
import 'package:d_firebase_authentication/domain/auth/model/email_password_credentials.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/email_and_password_sign_in_error.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user_session.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/service/token_storage_service.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/register_by_email_use_case.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/send_verification_email_use_case.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_cubit.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_presentation_event.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'register_cubit_test.mocks.dart';

@GenerateMocks(<Type>[
  AuthService,
  TokenStorageService,
  GeneralService,
  ResendEmailTimeDataSource,
  AnalyticsService,
])
void main() {
  late AuthService authService;
  late TokenStorageService tokenStorageService;
  late GeneralService generalService;
  late ResendEmailTimeDataSource resendEmailTimeDataSource;

  late AnalyticsService analyticsService;
  late RegisterByEmailUseCase registerByEmailUseCase;
  late SendVerificationEmailUseCase sendVerificationEmailUseCase;

  late RegisterCubit cubit;

  const EmailPasswordCredentials credentials = EmailPasswordCredentials(email: 'email', password: 'password');

  final LoggedUserSession userSession = LoggedUserSession(
    email: 'email',
    id: 'id',
    token: 'token',
    tokenExpirationTime: DateTime(2025, 1, 1, 15),
    isEmailVerified: true,
    isNewUser: false,
  );

  final int currentTimestamp = DateTime(2025, 1, 1, 1).millisecondsSinceEpoch;

  setUp(() {
    authService = MockAuthService();
    tokenStorageService = MockTokenStorageService();
    generalService = MockGeneralService();
    analyticsService = MockAnalyticsService();
    resendEmailTimeDataSource = ResendEmailTimeDataSource(generalService);
    registerByEmailUseCase = RegisterByEmailUseCase(
      authService,
      tokenStorageService,
    );
    sendVerificationEmailUseCase = SendVerificationEmailUseCase(authService, resendEmailTimeDataSource, generalService);

    cubit = RegisterCubit(registerByEmailUseCase, sendVerificationEmailUseCase, analyticsService);
  });

  test('has initial state', () {
    expect(cubit.state, const RegisterStateInitial());
  });

  group('registerByEmail', () {
    blocTest<RegisterCubit, RegisterState>(
      'emits Loading state',
      build: () => cubit,
      act: (_) => cubit.registerByEmail(credentials),
      setUp: () {
        when(
          authService.registerByEmail(credentials),
        ).thenAnswer((_) async => Success<EmailAndPasswordAuthenticationError, LoggedUserSession>(userSession));
        when(
          tokenStorageService.saveToken(userSession.token, userSession.tokenExpirationTime),
        ).thenAnswer((_) async => const Success<PlatformError, void>(null));
        when(authService.sendVerificationEmail()).thenAnswer((_) async => const Success<FirebaseError, void>(null));
        when(generalService.currentTimestamp).thenAnswer((_) => currentTimestamp);
      },
      expect: () => <RegisterState>[const RegisterStateLoading()],
    );

    test('emits RegisterSuccess on success', () async {
      when(
        authService.registerByEmail(credentials),
      ).thenAnswer((_) async => Success<EmailAndPasswordAuthenticationError, LoggedUserSession>(userSession));
      when(tokenStorageService.saveToken(userSession.token, userSession.tokenExpirationTime)).thenAnswer((_) async => const Success<PlatformError, void>(null));
      when(authService.sendVerificationEmail()).thenAnswer((_) async => const Success<FirebaseError, void>(null));
      when(generalService.currentTimestamp).thenAnswer((_) => currentTimestamp);

      expect(cubit.presentation, emits(isA<RegisterSuccess>()));

      await cubit.registerByEmail(credentials);
    });

    test('emits RegisterFailure on failure', () async {
      when(
        authService.registerByEmail(credentials),
      ).thenAnswer((_) async => const Failure<EmailAndPasswordAuthenticationError, LoggedUserSession>(EmailTaken()));
      when(tokenStorageService.saveToken(userSession.token, userSession.tokenExpirationTime)).thenAnswer((_) async => const Success<PlatformError, void>(null));
      when(authService.sendVerificationEmail()).thenAnswer((_) async => const Success<FirebaseError, void>(null));
      when(generalService.currentTimestamp).thenAnswer((_) => currentTimestamp);

      expect(cubit.presentation, emits(isA<RegisterFailure>()));

      await cubit.registerByEmail(credentials);
    });
  });
}
