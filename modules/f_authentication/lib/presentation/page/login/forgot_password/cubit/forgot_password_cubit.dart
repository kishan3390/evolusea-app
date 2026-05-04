import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reset_password_exception.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/send_reset_password_email_use_case.dart';
import 'package:f_authentication/presentation/page/login/forgot_password/cubit/forgot_password_presentation_event.dart';
import 'package:f_authentication/presentation/page/login/forgot_password/cubit/forgot_password_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ForgotPasswordCubit extends DorCubit<ForgotPasswordState>
    with BlocPresentationMixin<ForgotPasswordState, ForgotPasswordPresentationEvent> {
  final SendResetPasswordEmailUseCase _sendResetPasswordEmailUseCase;
  final AnalyticsService _analyticsService;

  ForgotPasswordCubit(this._sendResetPasswordEmailUseCase, this._analyticsService)
    : super(const ForgotPasswordStateInitial());

  Future<void> resetPassword(String email) async {
    emit(const ForgotPasswordStateLoading());

    final String trimmedEmail = email.trim();
    unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.resetPasswordRequested));
    final Either<ResetPasswordError, void> result = await _sendResetPasswordEmailUseCase(trimmedEmail);
    result.fold(
      (ResetPasswordError error) {
        if (error is ResetPasswordEmailDelayError) {
          emitPresentation(const ResetPasswordResendCountdownActive());
        }
        emitPresentation(ResetPasswordLinkSentFailure(error));
        emit(const ForgotPasswordStateInitial());
      },
      (void _) {
        emit(const ForgotPasswordStateInitial());
        emitPresentation(const ResetPasswordLinkSentSuccess());
      },
    );
  }
}
