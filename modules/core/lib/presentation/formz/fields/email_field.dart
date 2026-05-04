import 'package:core/generated/l10n.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';

class EmailIsInvalid implements ValidationError {
  const EmailIsInvalid();
}

class GenericEmailFieldErrorMessages extends GenericDorFormzFieldErrorMessages {
  const GenericEmailFieldErrorMessages();

  @override
  @protected
  Map<Type, ErrorMessageGetter> get messageGetters => <Type, ErrorMessageGetter>{
    ...super.messageGetters,
    EmailIsInvalid: getInvalidEmailMessage,
  };

  @override
  String getFieldIsEmptyMessage() => CoreStrings.current.generic_email_field_validation_email_is_empty;

  String getInvalidEmailMessage() => CoreStrings.current.generic_email_field_validation_email_is_invalid;
}

mixin EmailValidatorMixin {
  ValidationError? validateEmail(String value, bool isRequired) {
    final String trimmedValue = value.trim();
    final bool isInvalid = !_validate(trimmedValue);
    final bool hasValue = trimmedValue.isNotEmpty;

    if (isInvalid && (isRequired || hasValue)) {
      return const EmailIsInvalid();
    }
    return null;
  }

  bool _validate(String email) {
    /// Check if the TLD is at least 2 characters long - [EmailValidator.validate] does not check this.
    final bool isTldValid = email.split('.').last.length >= 2;
    return EmailValidator.validate(email) && isTldValid;
  }
}

abstract class EmailField extends DorFormzField<String, GenericEmailFieldErrorMessages> with EmailValidatorMixin {
  const EmailField.pure({required super.isRequired, super.value}) : super.pure();

  const EmailField.dirty({required super.isRequired, super.value}) : super.dirty();

  const EmailField.withError({required super.isRequired, required ValidationError super.error, super.value})
    : super.withError();

  @override
  ValidationError? validator(String? newValue) {
    final ValidationError? validationError = super.validator(newValue);
    if (validationError != null) {
      return validationError;
    }
    if (newValue != null) {
      return validateEmail(newValue, isRequired);
    }
    return null;
  }
}

class RequiredEmailField extends EmailField {
  const RequiredEmailField.pure({super.value}) : super.pure(isRequired: true);

  const RequiredEmailField.dirty({super.value}) : super.dirty(isRequired: true);

  const RequiredEmailField.withError({required super.error, super.value}) : super.withError(isRequired: true);
}

class OptionalEmailField extends EmailField {
  const OptionalEmailField.pure({super.value}) : super.pure(isRequired: false);

  const OptionalEmailField.dirty({super.value}) : super.dirty(isRequired: false);

  const OptionalEmailField.withError({required super.error, super.value}) : super.withError(isRequired: false);
}
