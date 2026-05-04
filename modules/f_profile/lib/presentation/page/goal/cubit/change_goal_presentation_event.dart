import 'package:equatable/equatable.dart';

sealed class ChangeGoalPresentationEvent extends Equatable {
  const ChangeGoalPresentationEvent();

  @override
  List<Object?> get props => <Object>[];
}

class ChangeGoalSuccess extends ChangeGoalPresentationEvent {
  const ChangeGoalSuccess();
}

class ChangeGoalError extends ChangeGoalPresentationEvent {
  const ChangeGoalError();
}
