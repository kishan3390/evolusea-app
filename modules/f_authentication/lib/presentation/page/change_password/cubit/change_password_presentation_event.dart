import 'package:equatable/equatable.dart';

sealed class ChangePasswordPresentationEvent extends Equatable {
  const ChangePasswordPresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

class ChangePasswordError extends ChangePasswordPresentationEvent {
  const ChangePasswordError();
}

class ChangePasswordWrongPassword extends ChangePasswordPresentationEvent {
  const ChangePasswordWrongPassword();
}

class ChangePasswordSuccess extends ChangePasswordPresentationEvent {
  const ChangePasswordSuccess();
}
