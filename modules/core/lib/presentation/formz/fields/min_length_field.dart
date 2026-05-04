import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:flutter/foundation.dart';

class ValueIsTooShort implements ValidationError {
  const ValueIsTooShort();
}

abstract class MinLengthFieldErrorMessages extends GenericDorFormzFieldErrorMessages {
  const MinLengthFieldErrorMessages();

  @override
  @protected
  Map<Type, ErrorMessageGetter> get messageGetters => <Type, ErrorMessageGetter>{
    ...super.messageGetters,
    ValueIsTooShort: getValueIsTooShortMessage,
  };

  String getValueIsTooShortMessage();
}

abstract class MinLengthField extends DorFormzField<String, MinLengthFieldErrorMessages> {
  final int minLength;

  const MinLengthField.pure({required super.isRequired, required this.minLength, super.value}) : super.pure();

  const MinLengthField.dirty({required super.isRequired, required this.minLength, super.value}) : super.dirty();

  const MinLengthField.withError({
    required ValidationError super.error,
    required super.isRequired,
    required this.minLength,
    super.value,
  }) : super.withError();

  @override
  ValidationError? validator(String? newValue) {
    final ValidationError? validationError = super.validator(newValue);
    if (validationError != null) {
      return validationError;
    }
    if (newValue != null && newValue.length < minLength) {
      return const ValueIsTooShort();
    }
    return null;
  }
}

class OptionalMinLengthField extends MinLengthField {
  const OptionalMinLengthField.pure({required super.minLength, super.value}) : super.pure(isRequired: false);

  const OptionalMinLengthField.dirty({required super.minLength, super.value}) : super.dirty(isRequired: false);

  const OptionalMinLengthField.withError({required super.error, required super.minLength, super.value})
    : super.withError(isRequired: false);
}

class RequiredMinLengthField extends MinLengthField {
  const RequiredMinLengthField.pure({required super.minLength, super.value}) : super.pure(isRequired: true);

  const RequiredMinLengthField.dirty({required super.minLength, super.value}) : super.dirty(isRequired: true);

  const RequiredMinLengthField.withError({required super.error, required super.minLength, super.value})
    : super.withError(isRequired: true);
}
