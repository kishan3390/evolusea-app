import 'package:d_firebase_authentication/domain/auth/model/exceptions/email_and_password_sign_in_error.dart';
import 'package:equatable/equatable.dart';

sealed class RegisterPresentationEvent extends Equatable {
  const RegisterPresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

final class RegisterSuccess extends RegisterPresentationEvent {
  final String email;

  const RegisterSuccess(this.email);

  @override
  List<Object> get props => <Object>[email];
}

final class RegisterFailure extends RegisterPresentationEvent {
  final EmailAndPasswordAuthenticationError error;

  const RegisterFailure(this.error);

  @override
  List<Object> get props => <Object>[error];
}
