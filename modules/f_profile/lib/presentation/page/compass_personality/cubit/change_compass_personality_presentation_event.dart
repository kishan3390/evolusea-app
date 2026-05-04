import 'package:equatable/equatable.dart';

sealed class ChangeCompassPersonalityPresentationEvent extends Equatable {
  const ChangeCompassPersonalityPresentationEvent();

  @override
  List<Object?> get props => <Object>[];
}

class ChangeCompassPersonalitySuccess extends ChangeCompassPersonalityPresentationEvent {
  const ChangeCompassPersonalitySuccess();
}

class ChangeCompassPersonalityError extends ChangeCompassPersonalityPresentationEvent {
  const ChangeCompassPersonalityError();
}
