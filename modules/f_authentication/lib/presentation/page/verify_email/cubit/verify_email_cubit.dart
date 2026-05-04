import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_firebase_authentication/domain/auth/model/account.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reset_password_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/send_reset_password_email_use_case.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/send_verification_email_use_case.dart';
import 'package:d_firebase_notifications/domain/service/push_notifications_service.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:f_authentication/presentation/page/verify_email/cubit/verify_email_presentation_event.dart';
import 'package:f_authentication/presentation/page/verify_email/cubit/verify_email_state.dart';
import 'package:injectable/injectable.dart';

enum VerifyEmailErrorType { sendingEmail, generic }

@injectable
class VerifyEmailCubit extends DorCubit<VerifyEmailState>
    with BlocPresentationMixin<VerifyEmailState, VerifyEmailPresentationEvent> {
  final AuthService _authService;
  final SendVerificationEmailUseCase _sendVerificationEmailUseCase;
  final LogoutUseCase _logoutUseCase;
  final SendResetPasswordEmailUseCase _sendResetPasswordEmailUseCase;
  final AnalyticsService _analyticsService;
  final PaymentService _paymentService;
  final PushNotificationsService _pushNotificationsService;

  VerifyEmailCubit(
    this._authService,
    this._sendVerificationEmailUseCase,
    this._logoutUseCase,
    this._sendResetPasswordEmailUseCase,
    this._analyticsService,
    this._paymentService,
    this._pushNotificationsService,
  ) : super(const VerifyEmailInitialState());

  late int _secondsLeft;
  late String _email;
  Timer? _timer;
  bool _isLoading = false;

  void init() {
    final LoggedUser? user = _authService.currentUser;
    final String? forgotPasswordEmail = _authService.getForgotPasswordEmail();

    if ((user == null && forgotPasswordEmail == null) || user is! EmailLoggedUser?) {
      emit(const VerifyEmailErrorState());
    } else {
      _email = user?.email ?? forgotPasswordEmail!;
      _startTimer();
    }
  }

  Future<void> sendVerificationEmail() async {
    _emitLoadedState(isLoading: true);

    final Either<FirebaseError, void> result = await _sendVerificationEmailUseCase();
    result.fold(
      (FirebaseError error) {
        unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.signupEmailFailed));
        _emitShowErrorSnackBar(VerifyEmailErrorType.sendingEmail);
        _emitLoadedState(isLoading: false);
      },
      (_) {
        _startTimer();
        _emitSuccessSnackBar();
        _emitLoadedState(isLoading: false);
      },
    );
  }

  Future<void> sendResetPasswordEmail() async {
    _emitLoadedState(isLoading: true);

    final Either<ResetPasswordError, void> result = await _sendResetPasswordEmailUseCase(_email);
    result.fold(
      (ResetPasswordError error) {
        _emitShowErrorSnackBar(VerifyEmailErrorType.sendingEmail);
        _emitLoadedState(isLoading: false);
      },
      (_) {
        _startTimer();
        _emitSuccessSnackBar();
        _emitLoadedState(isLoading: false);
      },
    );
  }

  Future<void> logout() async {
    final Either<GenericError, void> result = await _logoutUseCase();
    result.fold(
      (GenericError error) => _emitShowErrorSnackBar(VerifyEmailErrorType.generic),
      (_) => emitPresentation(const VerifyEmailLoggedOut()),
    );
  }

  void _startTimer() {
    _timer?.cancel();
    _secondsLeft = _authService.getRemainingTimeToResendEmail().inSeconds;
    _emitLoadedState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _countDown());
  }

  void _countDown() {
    if (_secondsLeft == 0) {
      _timer?.cancel();
    }

    if (_secondsLeft > 0) {
      _secondsLeft = _authService.getRemainingTimeToResendEmail().inSeconds;
      _emitLoadedState();
    }

    //every 5 seconds we reload user to check if email was verified as suggested in github issue: https://github.com/firebase/flutterfire/issues/8777#issuecomment-1139149836
    if (_secondsLeft % 5 == 0) {
      _reloadUser();
    }
  }

  Future<void> _reloadUser() async {
    await _authService.reloadCurrentUser();
    final LoggedUser? user = _authService.currentUser;
    if (user is! EmailLoggedUser?) {
      return;
    }
    if (user?.emailVerified ?? false) {
      unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.signupEmailSucceeded));
      await _authService.refreshToken();
      final Either<HttpError, Account> account = await _authService.accountSync();
      account.fold(
        (HttpError error) => _emitShowErrorSnackBar(VerifyEmailErrorType.generic),
        (Account account) async {
          await _pushNotificationsService.registerNewToken();
          await _paymentService.setUserIdentifier(account.id);
        },
      );
      emitPresentation(const VerifyEmailGoToSuccessPage());
    }
  }

  void _emitShowErrorSnackBar(VerifyEmailErrorType type) => emitPresentation(VerifyEmailShowErrorSnackBar(type));

  void _emitLoadedState({bool? isLoading}) {
    if (isLoading != null) {
      _isLoading = isLoading;
    }
    emit(VerifyEmailLoadedState(email: _email, secondsLeftToRefresh: _secondsLeft, isLoading: isLoading ?? _isLoading));
  }

  void _emitSuccessSnackBar() => emitPresentation(const VerifyEmailEmailWasSentSnackBar());

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
