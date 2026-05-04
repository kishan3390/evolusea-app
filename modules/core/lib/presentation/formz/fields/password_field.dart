import 'package:core/generated/l10n.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

class PasswordIsTooWeak with EquatableMixin implements ValidationError {
  final List<PasswordRequirementMatcher> failedMatchers;

  const PasswordIsTooWeak(this.failedMatchers);

  @override
  List<Object?> get props => <Object?>[failedMatchers];
}

abstract interface class PasswordRequirementMatcher {
  const PasswordRequirementMatcher();

  bool matches(String value);
}

class LowercaseLetterMatcher implements PasswordRequirementMatcher {
  const LowercaseLetterMatcher();

  @override
  bool matches(String value) => value.contains(RegExp('[a-z]'));
}

class UppercaseLetterMatcher implements PasswordRequirementMatcher {
  const UppercaseLetterMatcher();

  @override
  bool matches(String value) => value.contains(RegExp('[A-Z]'));
}

class NumberMatcher implements PasswordRequirementMatcher {
  const NumberMatcher();

  @override
  bool matches(String value) => value.contains(RegExp(r'\d'));
}

class SpecialCharactersMatcher implements PasswordRequirementMatcher {
  const SpecialCharactersMatcher();

  // Matches any special character from the following list: ~`!@#$%^&*()_+-={[}]|:;"'<,>.?/
  static const String _allowedSpecialCharacters = '~`!@#\$%^&*\\(\\)_\\-+={\\[}\\]|:;"\'<,>\\.\\?\\/';
  @override
  bool matches(String value) => value.contains(RegExp('[$_allowedSpecialCharacters]'));
}

class Min8CharactersMatcher implements PasswordRequirementMatcher {
  const Min8CharactersMatcher();

  @override
  bool matches(String value) => value.length >= 8;
}

class GenericPasswordFieldErrorMessages extends GenericDorFormzFieldErrorMessages {
  const GenericPasswordFieldErrorMessages();

  @override
  @protected
  Map<Type, ErrorMessageGetter> get messageGetters => <Type, ErrorMessageGetter>{
    ...super.messageGetters,
    PasswordIsTooWeak: getPasswordIsTooWeakMessage,
  };

  @override
  String? getFieldIsEmptyMessage() => CoreStrings.current.generic_password_field_validation_password_is_empty;

  String? getPasswordIsTooWeakMessage() => CoreStrings.current.generic_password_field_validation_password_is_too_weak;
}

class PasswordField extends DorFormzField<String, GenericPasswordFieldErrorMessages> {
  final List<PasswordRequirementMatcher> matchers = <PasswordRequirementMatcher>[
    const LowercaseLetterMatcher(),
    const UppercaseLetterMatcher(),
    const NumberMatcher(),
    const SpecialCharactersMatcher(),
    const Min8CharactersMatcher(),
  ];

  PasswordField.pure({super.value}) : super.pure(isRequired: true);
  PasswordField.dirty({super.value}) : super.dirty(isRequired: true);
  PasswordField.withError({required ValidationError super.error, super.value}) : super.withError(isRequired: true);

  @override
  ValidationError? validator(String? newValue) {
    final ValidationError? error = super.validator(newValue);
    if (error != null) {
      return error;
    }
    final List<PasswordRequirementMatcher> failedMatchers = matchers
        .where((PasswordRequirementMatcher matcher) => !matcher.matches(newValue!))
        .toList();
    return failedMatchers.isNotEmpty ? PasswordIsTooWeak(failedMatchers) : null;
  }
}
