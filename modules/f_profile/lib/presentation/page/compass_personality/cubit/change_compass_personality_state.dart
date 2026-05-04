import 'package:core/domain/enums/compass_personality.dart';
import 'package:equatable/equatable.dart';

sealed class ChangeCompassPersonalityState extends Equatable {
  const ChangeCompassPersonalityState();

  @override
  List<Object?> get props => <Object>[];
}

class ChangeCompassPersonalityStateInitial extends ChangeCompassPersonalityState {
  const ChangeCompassPersonalityStateInitial();
}

class ChangeCompassPersonalityStateError extends ChangeCompassPersonalityState {
  const ChangeCompassPersonalityStateError();
}

class ChangeCompassPersonalityStateLoaded extends ChangeCompassPersonalityState {
  final CompassPersonality currentPersonality;
  final CompassPersonality selectedPersonality;

  const ChangeCompassPersonalityStateLoaded({
    required this.currentPersonality,
    required this.selectedPersonality,
  });

  ChangeCompassPersonalityStateLoaded copyWith({
    CompassPersonality? currentPersonality,
    CompassPersonality? selectedPersonality,
  }) => ChangeCompassPersonalityStateLoaded(
    currentPersonality: currentPersonality ?? this.currentPersonality,
    selectedPersonality: selectedPersonality ?? this.selectedPersonality,
  );

  @override
  List<Object?> get props => <Object?>[currentPersonality, selectedPersonality];
}

class ChangeCompassPersonalityStateLoading extends ChangeCompassPersonalityState {
  final CompassPersonality currentPersonality;
  final CompassPersonality selectedPersonality;

  const ChangeCompassPersonalityStateLoading({
    required this.currentPersonality,
    required this.selectedPersonality,
  });

  @override
  List<Object?> get props => <Object?>[currentPersonality, selectedPersonality];
}
