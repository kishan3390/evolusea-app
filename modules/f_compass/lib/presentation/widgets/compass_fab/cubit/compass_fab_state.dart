import 'package:equatable/equatable.dart';

sealed class CompassFabState extends Equatable {
  const CompassFabState();

  @override
  List<Object> get props => <Object>[];
}

class CompassFabIdle extends CompassFabState {
  const CompassFabIdle();
}

class CompassFabLoading extends CompassFabState {
  const CompassFabLoading();
}