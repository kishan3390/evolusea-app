import 'package:equatable/equatable.dart';

sealed class AppleSignInState extends Equatable {
  const AppleSignInState();

  @override
  List<Object?> get props => <Object?>[];
}

class AppleSignInInitial extends AppleSignInState {
  const AppleSignInInitial();
}

class AppleSignInSuccess extends AppleSignInState {
  const AppleSignInSuccess();
}

class AppleSignInNewUser extends AppleSignInState {
  const AppleSignInNewUser();
}

class AppleSignInFailure extends AppleSignInState {
  const AppleSignInFailure();
}
