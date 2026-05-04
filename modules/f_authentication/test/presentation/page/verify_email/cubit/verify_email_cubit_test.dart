import 'package:bloc_test/bloc_test.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reset_password_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/send_reset_password_email_use_case.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/send_verification_email_use_case.dart';
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart';
import 'package:d_firebase_notifications/utils/error/push_notification_error.dart';
import 'package:f_authentication/presentation/page/verify_email/cubit/verify_email_cubit.dart';
import 'package:f_authentication/presentation/page/verify_email/cubit/verify_email_presentation_event.dart';
import 'package:f_authentication/presentation/page/verify_email/cubit/verify_email_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:d_payments/domain/service/payment_service.dart';

import 'verify_email_cubit_test.mocks.dart';

@GenerateMocks(<Type>[
  AuthService,
  SendVerificationEmailUseCase,
  LogoutUseCase,
  SendResetPasswordEmailUseCase,
  AnalyticsService,
  UserService,
  PaymentService,
  PushNotificationsService,
])
void main() {
  late MockAuthService mockAuthService;
  late SendVerificationEmailUseCase mockSendVerificationEmailUseCase;
  late LogoutUseCase mockLogoutUseCase;
  late SendResetPasswordEmailUseCase mockSendResetPasswordEmailUseCase;
  late AnalyticsService mockAnalyticsService;
  late VerifyEmailCubit cubit;
  late PaymentService paymentService;
  late PushNotificationsService pushNotificationsService;

  const String email = 'email@email.com';

  setUp(() {
    mockAuthService = MockAuthService();
    mockSendVerificationEmailUseCase = MockSendVerificationEmailUseCase();
    mockLogoutUseCase = MockLogoutUseCase();
    mockSendResetPasswordEmailUseCase = MockSendResetPasswordEmailUseCase();
    mockAnalyticsService = MockAnalyticsService();
    paymentService = MockPaymentService();
    pushNotificationsService = MockPushNotificationsService();

    when(
      mockAuthService.currentUser,
    ).thenReturn(const EmailLoggedUser(email: email, id: 'id', emailVerified: false, isNewUser: false));
    when(
      mockSendVerificationEmailUseCase(),
    ).thenAnswer((_) async => const Success<FirebaseError, void>(null));
    when(
      mockLogoutUseCase(),
    ).thenAnswer((_) => Future<Either<FirebaseError, void>>.value(const Success<FirebaseError, void>(null)));
    when(
      mockSendResetPasswordEmailUseCase(email),
    ).thenAnswer((_) => Future<Either<ResetPasswordError, void>>.value(const Success<ResetPasswordError, void>(null)));
    when(mockAuthService.getForgotPasswordEmail()).thenReturn(email);
    when(
      mockAuthService.reloadCurrentUser(),
    ).thenAnswer((_) => Future<Either<FirebaseError, void>>.value(const Success<FirebaseError, void>(null)));
    when(mockAuthService.getRemainingTimeToResendEmail()).thenReturn(Duration.zero);

    cubit = VerifyEmailCubit(
      mockAuthService,
      mockSendVerificationEmailUseCase,
      mockLogoutUseCase,
      mockSendResetPasswordEmailUseCase,
      mockAnalyticsService,
      paymentService,
      pushNotificationsService,
    );

    when(
      pushNotificationsService.registerNewToken(),
    ).thenAnswer((_) async => const Success<PushNotificationError, void>(null));
  });

  group('VerifyEmailCubit', () {
    test('VerifyEmailCubit has initial state', () {
      expect(cubit.state, const VerifyEmailInitialState());
    });

    blocTest<VerifyEmailCubit, VerifyEmailState>(
      'emits [VerifyEmailLoadedState, VerifyEmailLoadedState] when sendVerificationEmail is successful',
      build: () => cubit,
      setUp: () {
        when(
          mockAuthService.sendVerificationEmail(),
        ).thenAnswer((_) => Future<Either<FirebaseError, void>>.value(const Success<FirebaseError, void>(null)));
        cubit.init();
      },
      act: (VerifyEmailCubit cubit) => cubit.sendVerificationEmail(),
      expect: () => <VerifyEmailState>[
        const VerifyEmailLoadedState(email: email, secondsLeftToRefresh: 0, isLoading: true),
        const VerifyEmailLoadedState(email: email, secondsLeftToRefresh: 0, isLoading: false),
      ],
    );

    test('emits VerifyEmailEmailWasSentSnackBar event when sendVerificationEmail is successful', () async {
      when(
        mockAuthService.sendVerificationEmail(),
      ).thenAnswer((_) => Future<Either<FirebaseError, void>>.value(const Success<FirebaseError, void>(null)));
      cubit.init();

      expect(
        cubit.presentation,
        emits(isA<VerifyEmailEmailWasSentSnackBar>()),
      );

      await cubit.sendVerificationEmail();
    });

    blocTest<VerifyEmailCubit, VerifyEmailState>(
      'emits [VerifyEmailLoadedState, VerifyEmailLoadedState] when sendVerificationEmail fails',
      build: () => cubit,
      setUp: () {
        when(
          mockAuthService.sendVerificationEmail(),
        ).thenAnswer(
          (_) => Future<Either<FirebaseError, void>>.value(const Failure<FirebaseError, void>(FirebaseError())),
        );
        cubit.init();
      },
      act: (VerifyEmailCubit cubit) => cubit.sendVerificationEmail(),
      expect: () => <VerifyEmailState>[
        const VerifyEmailLoadedState(email: email, secondsLeftToRefresh: 0, isLoading: true),
        const VerifyEmailLoadedState(email: email, secondsLeftToRefresh: 0, isLoading: false),
      ],
    );

    blocTest<VerifyEmailCubit, VerifyEmailState>(
      'emits [VerifyEmailLoadedState, VerifyEmailEmailWasSentSnackBarState, VerifyEmailLoadedState] when sendResetPasswordEmail is successful',
      build: () => cubit,
      setUp: () {
        when(mockAuthService.sendResetPasswordEmail(any)).thenAnswer(
          (_) => Future<Either<ResetPasswordError, void>>.value(const Success<ResetPasswordError, void>(null)),
        );
        cubit.init();
      },
      act: (VerifyEmailCubit cubit) => cubit.sendResetPasswordEmail(),
      expect: () => <VerifyEmailState>[
        const VerifyEmailLoadedState(email: email, secondsLeftToRefresh: 0, isLoading: true),
        const VerifyEmailLoadedState(email: email, secondsLeftToRefresh: 0, isLoading: false),
      ],
    );

    test('emits VerifyEmailEmailWasSentSnackBar event when sendResetPassword is successful', () async {
      when(mockAuthService.sendResetPasswordEmail(any)).thenAnswer(
        (_) => Future<Either<ResetPasswordError, void>>.value(const Success<ResetPasswordError, void>(null)),
      );
      cubit.init();

      expect(
        cubit.presentation,
        emits(isA<VerifyEmailEmailWasSentSnackBar>()),
      );

      await cubit.sendResetPasswordEmail();
    });

    blocTest<VerifyEmailCubit, VerifyEmailState>(
      'emits [VerifyEmailLoadedState, VerifyEmailShowErrorSnackBarState, VerifyEmailIdleState, VerifyEmailLoadedState] when sendResetPasswordEmail fails',
      build: () => cubit,
      setUp: () {
        when(
          mockAuthService.sendResetPasswordEmail(any),
        ).thenAnswer((_) async => const Failure<ResetPasswordError, void>(UserNotFound()));
        cubit.init();
      },
      act: (VerifyEmailCubit cubit) => cubit.sendResetPasswordEmail(),
      expect: () => <VerifyEmailState>[
        const VerifyEmailLoadedState(email: email, secondsLeftToRefresh: 0, isLoading: true),
        const VerifyEmailLoadedState(email: email, secondsLeftToRefresh: 0, isLoading: false),
      ],
    );

    test('emits VerifyEmailShowErrorSnackBar event when sendVerification fails', () async {
      when(
        mockSendVerificationEmailUseCase(),
      ).thenAnswer((_) async => const Failure<FirebaseError, void>(FirebaseError()));
      cubit.init();

      expect(cubit.presentation, emits(const VerifyEmailShowErrorSnackBar(VerifyEmailErrorType.sendingEmail)));

      await cubit.sendVerificationEmail();
    });

    test('emits VerifyEmailShowErrorSnackBar event when sendResetPasswordEmail fails', () async {
      when(
        mockSendResetPasswordEmailUseCase(email),
      ).thenAnswer((_) async => const Failure<ResetPasswordError, void>(UserNotFound()));
      cubit.init();

      expect(cubit.presentation, emits(const VerifyEmailShowErrorSnackBar(VerifyEmailErrorType.sendingEmail)));

      await cubit.sendResetPasswordEmail();
    });
  });
}
