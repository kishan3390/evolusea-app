import 'package:d_firebase_authentication/domain/auth/model/exceptions/reset_password_exception.dart';
import 'package:equatable/equatable.dart';

sealed class ForgotPasswordPresentationEvent extends Equatable {
  const ForgotPasswordPresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

final class ResetPasswordLinkSentSuccess extends ForgotPasswordPresentationEvent {
  const ResetPasswordLinkSentSuccess();
}

final class ResetPasswordLinkSentFailure extends ForgotPasswordPresentationEvent {
  final ResetPasswordError error;

  const ResetPasswordLinkSentFailure(this.error);

  @override
  List<Object> get props => <Object>[error];
}

final class ResetPasswordResendCountdownActive extends ForgotPasswordPresentationEvent {
  const ResetPasswordResendCountdownActive();
}
