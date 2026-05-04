import 'package:core/generated/l10n.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:flutter/foundation.dart';

class ValueDoesNotMatchRegex implements ValidationError {
  const ValueDoesNotMatchRegex();
}

class RequiredRegexRestrictedFieldErrorMessages extends GenericDorFormzFieldErrorMessages {
  final String validationMessage;

  const RequiredRegexRestrictedFieldErrorMessages({required this.validationMessage});

  @override
  @protected
  Map<Type, ErrorMessageGetter> get messageGetters => <Type, ErrorMessageGetter>{
        ...super.messageGetters,
        ValueDoesNotMatchRegex: getValueDoesNotMatchRegexMessage,
      };

  @override
  String? getFieldIsEmptyMessage() => CoreStrings.current.generic_required_field_validation_field_is_empty;

  String getValueDoesNotMatchRegexMessage() => validationMessage;
}

class RegexRestrictedField extends DorFormzField<String, RequiredRegexRestrictedFieldErrorMessages> {
  final RegExp pattern;

  const RegexRestrictedField.pure({required super.isRequired, required this.pattern, super.value}) : super.pure();

  const RegexRestrictedField.dirty({required super.isRequired, required this.pattern, super.value}) : super.dirty();

  @override
  ValidationError? validator(String? newValue) {
    final ValidationError? validationError = super.validator(newValue);
    if (validationError != null) {
      return validationError;
    }
    if (newValue != null && newValue.isNotEmpty && !pattern.hasMatch(newValue)) {
      return const ValueDoesNotMatchRegex();
    }
    return null;
  }
}
