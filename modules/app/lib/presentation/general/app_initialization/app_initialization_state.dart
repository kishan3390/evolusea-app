import 'package:core/utils/error_handling/generic_error.dart';
import 'package:equatable/equatable.dart';

sealed class AppInitializationState extends Equatable {
  const AppInitializationState();

  @override
  List<Object> get props => <Object>[];
}

class AppInitializationStateInitial extends AppInitializationState {
  const AppInitializationStateInitial();
}

class AppInitializationStateInitialized extends AppInitializationState {
  const AppInitializationStateInitialized();
}

class AppInitializationStateLoading extends AppInitializationState {
  const AppInitializationStateLoading();
}

class AppInitializationStateActivated extends AppInitializationState {
  const AppInitializationStateActivated();
}

class AppInitializationStateError extends AppInitializationState {
  final GenericError failure;

  const AppInitializationStateError(this.failure);

  @override
  List<Object> get props => <Object>[failure];
}
