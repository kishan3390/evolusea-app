import 'package:core/domain/enums/belief_system.dart';
import 'package:core/domain/enums/country_code.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:core/presentation/formz/fields/regex_restricted_field.dart';
import 'package:equatable/equatable.dart';

sealed class EditPersonalDataState extends Equatable {
  const EditPersonalDataState();

  @override
  List<Object?> get props => <Object>[];
}

class EditPersonalDataStateInitial extends EditPersonalDataState {
  const EditPersonalDataStateInitial();
}

class EditPersonalDataStateError extends EditPersonalDataState {
  const EditPersonalDataStateError();
}

class EditPersonalDataStateLoaded extends EditPersonalDataState {
  final RegexRestrictedField username;
  final RequiredGenericField<BeliefSystem> beliefSystem;
  final RequiredGenericField<CountryCode> countryCode;
  final OptionalLengthRestrictedField aboutYou;
  final bool isLoading;

  const EditPersonalDataStateLoaded({
    required this.username,
    required this.beliefSystem,
    required this.countryCode,
    required this.aboutYou,
    this.isLoading = false,
  });

  bool get isValid => username.isValid && beliefSystem.isValid && countryCode.isValid && aboutYou.isValid;

  EditPersonalDataStateLoaded copyWith({
    RegexRestrictedField? username,
    RequiredGenericField<BeliefSystem>? beliefSystem,
    RequiredGenericField<CountryCode>? countryCode,
    OptionalLengthRestrictedField? aboutYou,
    bool? isLoading,
  }) => EditPersonalDataStateLoaded(
    username: username ?? this.username,
    beliefSystem: beliefSystem ?? this.beliefSystem,
    countryCode: countryCode ?? this.countryCode,
    aboutYou: aboutYou ?? this.aboutYou,
    isLoading: isLoading ?? this.isLoading,
  );

  @override
  List<Object?> get props => <Object?>[
    username,
    beliefSystem,
    countryCode,
    aboutYou,
    isLoading,
  ];
}
