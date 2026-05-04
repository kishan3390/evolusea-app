import 'package:equatable/equatable.dart';

sealed class VerifyEmailState extends Equatable {
  const VerifyEmailState();

  @override
  List<Object> get props => <Object>[];
}

class VerifyEmailErrorState extends VerifyEmailState {
  const VerifyEmailErrorState();
}

class VerifyEmailInitialState extends VerifyEmailState {
  const VerifyEmailInitialState();
}

class VerifyEmailLoadedState extends VerifyEmailState {
  final int secondsLeftToRefresh;
  final String email;
  final bool isLoading;

  const VerifyEmailLoadedState({
    required this.secondsLeftToRefresh,
    required this.email,
    required this.isLoading,
  });

  @override
  List<Object> get props => <Object>[
    secondsLeftToRefresh,
    email,
    isLoading,
  ];
}
