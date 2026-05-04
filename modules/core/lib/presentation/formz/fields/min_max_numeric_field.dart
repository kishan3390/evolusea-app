import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:flutter/foundation.dart';

class ValueMustBeGreaterThanMin implements ValidationError {
  const ValueMustBeGreaterThanMin();
}

class ValueMustBeLesserThanMax implements ValidationError {
  const ValueMustBeLesserThanMax();
}

abstract class MinMaxNumericFieldErrorMessages extends GenericDorFormzFieldErrorMessages {
  const MinMaxNumericFieldErrorMessages();

  @override
  @protected
  Map<Type, ErrorMessageGetter> get messageGetters => <Type, ErrorMessageGetter>{
    ...super.messageGetters,
    ValueMustBeGreaterThanMin: getValueMustBeGreaterThanMinMessage,
    ValueMustBeLesserThanMax: getValueMustBeLessThanMaxMessage,
  };

  String getValueMustBeGreaterThanMinMessage();

  String getValueMustBeLessThanMaxMessage();
}

abstract class MinMaxNumericField<T extends num> extends DorFormzField<T, MinMaxNumericFieldErrorMessages> {
  final T? min;
  final T? max;

  const MinMaxNumericField.pure({required super.isRequired, this.min, this.max, super.value}) : super.pure();

  const MinMaxNumericField.dirty({required super.isRequired, this.min, this.max, super.value}) : super.dirty();

  @override
  ValidationError? validator(T? newValue) {
    final ValidationError? validationError = super.validator(newValue);
    if (validationError != null) {
      return validationError;
    }
    if (min != null && newValue != null && newValue < min!) {
      return const ValueMustBeGreaterThanMin();
    }
    if (max != null && newValue != null && newValue > max!) {
      return const ValueMustBeLesserThanMax();
    }
    return null;
  }
}

class OptionalMinMaxNumericField<T extends num> extends MinMaxNumericField<T> {
  const OptionalMinMaxNumericField.pure({super.min, super.max, super.value}) : super.pure(isRequired: false);

  const OptionalMinMaxNumericField.dirty({super.min, super.max, super.value}) : super.dirty(isRequired: false);
}

class RequiredMinMaxNumericField<T extends num> extends MinMaxNumericField<T> {
  const RequiredMinMaxNumericField.pure({super.min, super.max, super.value}) : super.pure(isRequired: true);

  const RequiredMinMaxNumericField.dirty({super.min, super.max, super.value}) : super.dirty(isRequired: true);
}
