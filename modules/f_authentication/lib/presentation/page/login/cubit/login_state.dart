import 'package:equatable/equatable.dart';

sealed class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => <Object>[];
}

final class LoginStateInitial extends LoginState {
  const LoginStateInitial();
}

final class LoginStateLoading extends LoginState {
  const LoginStateLoading();
}
