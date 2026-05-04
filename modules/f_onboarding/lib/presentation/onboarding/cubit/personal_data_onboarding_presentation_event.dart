import 'package:equatable/equatable.dart';

sealed class PersonalDataOnboardingPresentationEvent extends Equatable {
  const PersonalDataOnboardingPresentationEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class PersonalDataOnboardingError extends PersonalDataOnboardingPresentationEvent {
  final String? message;
  const PersonalDataOnboardingError({this.message});

  @override
  List<Object?> get props => <Object?>[message];
}

class PersonalDataOnboardingSuccess extends PersonalDataOnboardingPresentationEvent {
  const PersonalDataOnboardingSuccess();
}
