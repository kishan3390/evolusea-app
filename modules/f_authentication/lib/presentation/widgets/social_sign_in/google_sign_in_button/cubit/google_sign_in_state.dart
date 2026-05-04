import 'package:equatable/equatable.dart';

sealed class GoogleSignInState extends Equatable {
  const GoogleSignInState();

  @override
  List<Object?> get props => <Object?>[];
}

class GoogleSignInInitial extends GoogleSignInState {
  const GoogleSignInInitial();
}

class GoogleSignInSuccess extends GoogleSignInState {
  const GoogleSignInSuccess();
}

class GoogleSignInNewUser extends GoogleSignInState {
  const GoogleSignInNewUser();
}

class GoogleSignInFailure extends GoogleSignInState {
  const GoogleSignInFailure();
}
