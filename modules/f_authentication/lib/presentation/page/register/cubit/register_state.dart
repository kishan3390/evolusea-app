import 'package:equatable/equatable.dart';

sealed class RegisterState extends Equatable {
  const RegisterState();

  @override
  List<Object> get props => <Object>[];
}

class RegisterStateInitial extends RegisterState {
  const RegisterStateInitial();
}

final class RegisterStateLoading extends RegisterState {
  const RegisterStateLoading();
}
