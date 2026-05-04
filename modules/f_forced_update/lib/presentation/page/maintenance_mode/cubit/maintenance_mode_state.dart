import 'package:equatable/equatable.dart';

sealed class MaintenanceModeState extends Equatable {
  const MaintenanceModeState();

  @override
  List<Object> get props => <Object>[];
}

class MaintenanceModeInitialState extends MaintenanceModeState {
  const MaintenanceModeInitialState();
}

class MaintenanceModeActiveState extends MaintenanceModeState {
  const MaintenanceModeActiveState();
}

class MaintenanceModeNotActiveState extends MaintenanceModeState {
  const MaintenanceModeNotActiveState();
}
