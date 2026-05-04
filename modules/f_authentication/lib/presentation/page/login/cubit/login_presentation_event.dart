import 'package:d_firebase_authentication/domain/auth/model/exceptions/email_and_password_sign_in_error.dart';
import 'package:equatable/equatable.dart';

sealed class LoginPresentationEvent extends Equatable {
  const LoginPresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

final class LoginSuccess extends LoginPresentationEvent {
  const LoginSuccess();
}

final class LoginFailure extends LoginPresentationEvent {
  final EmailAndPasswordAuthenticationError error;

  const LoginFailure(this.error);

  @override
  List<Object> get props => <Object>[error];
}
