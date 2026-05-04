import 'package:core/generated/l10n.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:flutter/foundation.dart';

class ValueIsTooLong implements ValidationError {
  const ValueIsTooLong();
}

abstract class LengthRestrictedFieldErrorMessages extends GenericDorFormzFieldErrorMessages {
  const LengthRestrictedFieldErrorMessages();

  @override
  @protected
  Map<Type, ErrorMessageGetter> get messageGetters => <Type, ErrorMessageGetter>{
    ...super.messageGetters,
    ValueIsTooLong: getValueIsTooLongMessage,
  };

  String getValueIsTooLongMessage();
}

class GenericOptionalLengthRestrictedFieldErrorMessages extends GenericDorFormzFieldErrorMessages {
  const GenericOptionalLengthRestrictedFieldErrorMessages();

  @override
  @protected
  Map<Type, ErrorMessageGetter> get messageGetters => <Type, ErrorMessageGetter>{
    ...super.messageGetters,
    ValueIsTooLong: getValueIsTooLongMessage,
  };

  @override
  String? getFieldIsEmptyMessage() => null;

  String getValueIsTooLongMessage() =>
      CoreStrings.current.generic_optional_length_restricted_field_validation_value_is_too_long;
}

class GenericRequiredLengthRestrictedFieldErrorMessages extends GenericDorFormzFieldErrorMessages {
  const GenericRequiredLengthRestrictedFieldErrorMessages();

  @override
  @protected
  Map<Type, ErrorMessageGetter> get messageGetters => <Type, ErrorMessageGetter>{
    ...super.messageGetters,
    ValueIsTooLong: getValueIsTooLongMessage,
  };

  @override
  String? getFieldIsEmptyMessage() => CoreStrings.current.generic_required_field_validation_field_is_empty;

  String getValueIsTooLongMessage() =>
      CoreStrings.current.generic_required_length_restricted_field_validation_value_is_too_long;
}

abstract class LengthRestrictedField extends DorFormzField<String, LengthRestrictedFieldErrorMessages> {
  final int maxLength;

  const LengthRestrictedField.pure({required super.isRequired, required this.maxLength, super.value}) : super.pure();

  const LengthRestrictedField.dirty({required super.isRequired, required this.maxLength, super.value}) : super.dirty();

  @override
  ValidationError? validator(String? newValue) {
    final ValidationError? validationError = super.validator(newValue);
    if (validationError != null) {
      return validationError;
    }
    if (newValue != null && newValue.length > maxLength) {
      return const ValueIsTooLong();
    }
    return null;
  }
}

class OptionalLengthRestrictedField extends DorFormzField<String, GenericOptionalLengthRestrictedFieldErrorMessages> {
  final int maxLength;

  const OptionalLengthRestrictedField.pure({required this.maxLength, super.value}) : super.pure(isRequired: false);

  const OptionalLengthRestrictedField.dirty({required this.maxLength, super.value}) : super.dirty(isRequired: false);

  @override
  ValidationError? validator(String? newValue) {
    final ValidationError? validationError = super.validator(newValue);
    if (validationError != null) {
      return validationError;
    }
    if (newValue != null && newValue.length > maxLength) {
      return const ValueIsTooLong();
    }
    return null;
  }
}

class RequiredLengthRestrictedField extends DorFormzField<String, GenericRequiredLengthRestrictedFieldErrorMessages> {
  final int maxLength;

  const RequiredLengthRestrictedField.pure({required this.maxLength, super.value}) : super.pure(isRequired: true);

  const RequiredLengthRestrictedField.dirty({required this.maxLength, super.value}) : super.dirty(isRequired: true);

  @override
  ValidationError? validator(String? newValue) {
    final ValidationError? validationError = super.validator(newValue);
    if (validationError != null) {
      return validationError;
    }
    if (newValue != null && newValue.length > maxLength) {
      return const ValueIsTooLong();
    }
    return null;
  }
}
