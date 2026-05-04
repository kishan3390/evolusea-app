import 'package:core/domain/enums/belief_system.dart';
import 'package:core/domain/enums/compass_personality.dart';
import 'package:core/domain/enums/country_code.dart';
import 'package:core/domain/enums/goal.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

sealed class PersonalDataOnboardingState extends Equatable {
  const PersonalDataOnboardingState();

  @override
  List<Object?> get props => <Object?>[];
}

final class PersonalDataOnboardingAggregateState extends PersonalDataOnboardingState {
  final PersonalDataOnboardingFirstStep firstStep;
  final Goal goal;
  final CompassPersonality compassPersonality;
  final bool isLoading;

  const PersonalDataOnboardingAggregateState({
    required this.firstStep,
    required this.goal,
    required this.compassPersonality,
    this.isLoading = false,
  });

  PersonalDataOnboardingAggregateState copyWith({
    PersonalDataOnboardingFirstStep? firstStep,
    Goal? goal,
    CompassPersonality? compassPersonality,
    bool? isLoading,
  }) => PersonalDataOnboardingAggregateState(
    firstStep: firstStep ?? this.firstStep,
    goal: goal ?? this.goal,
    compassPersonality: compassPersonality ?? this.compassPersonality,
    isLoading: isLoading ?? this.isLoading,
  );

  @override
  List<Object?> get props => <Object?>[firstStep, goal, compassPersonality, isLoading];
}

final class PersonalDataOnboardingFirstStep extends Equatable with FormzMixin {
  final RequiredLengthRestrictedField username;
  final RequiredGenericField<BeliefSystem> beliefSystem;
  final RequiredGenericField<CountryCode> countryCode;
  final OptionalLengthRestrictedField aboutYou;

  const PersonalDataOnboardingFirstStep({
    required this.username,
    required this.beliefSystem,
    required this.countryCode,
    required this.aboutYou,
  });

  PersonalDataOnboardingFirstStep copyWith({
    RequiredLengthRestrictedField? username,
    RequiredGenericField<BeliefSystem>? beliefSystem,
    RequiredGenericField<CountryCode>? countryCode,
    OptionalLengthRestrictedField? aboutYou,
  }) => PersonalDataOnboardingFirstStep(
    username: username ?? this.username,
    beliefSystem: beliefSystem ?? this.beliefSystem,
    countryCode: countryCode ?? this.countryCode,
    aboutYou: aboutYou ?? this.aboutYou,
  );

  @override
  List<Object?> get props => <Object?>[...inputs];

  @override
  List<FormzInput<dynamic, ValidationError>> get inputs => <FormzInput<dynamic, ValidationError>>[
    username,
    beliefSystem,
    countryCode,
    aboutYou,
  ];
}
