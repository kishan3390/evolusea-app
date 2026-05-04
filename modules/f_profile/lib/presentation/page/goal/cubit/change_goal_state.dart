import 'package:core/domain/enums/goal.dart';
import 'package:equatable/equatable.dart';

sealed class ChangeGoalState extends Equatable {
  const ChangeGoalState();

  @override
  List<Object?> get props => <Object>[];
}

class ChangeGoalStateInitial extends ChangeGoalState {
  const ChangeGoalStateInitial();
}

class ChangeGoalStateError extends ChangeGoalState {
  const ChangeGoalStateError();
}

class ChangeGoalStateLoaded extends ChangeGoalState {
  final Goal currentGoal;
  final Goal selectedGoal;

  const ChangeGoalStateLoaded({
    required this.currentGoal,
    required this.selectedGoal,
  });

  ChangeGoalStateLoaded copyWith({
    Goal? currentGoal,
    Goal? selectedGoal,
  }) => ChangeGoalStateLoaded(
    currentGoal: currentGoal ?? this.currentGoal,
    selectedGoal: selectedGoal ?? this.selectedGoal,
  );

  @override
  List<Object?> get props => <Object?>[currentGoal, selectedGoal];
}

class ChangeGoalStateLoading extends ChangeGoalState {
  final Goal currentGoal;
  final Goal selectedGoal;

  const ChangeGoalStateLoading({
    required this.currentGoal,
    required this.selectedGoal,
  });

  @override
  List<Object?> get props => <Object?>[currentGoal, selectedGoal];
}
