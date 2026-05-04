import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:flutter/cupertino.dart';

abstract class CheckboxField extends GenericField<bool> {
  const CheckboxField.pure({required super.isRequired, super.value = false}) : super.pure();
  const CheckboxField.dirty({required super.isRequired, super.value = false}) : super.dirty();
  const CheckboxField.withError({required super.isRequired, required super.error, super.value = false})
    : super.withError();

  @override
  @mustCallSuper
  // We ignore must_call_super on purpose because for checkboxes the `isRequired` validation works differently than
  // for text fields - if it's required, but it's not checked then it's not valid.
  // ignore: must_call_super
  ValidationError? validator(bool? newValue) {
    if (super.isRequired && newValue == false) {
      return const FieldIsEmpty();
    }
    return null;
  }
}

class RequiredCheckboxField extends CheckboxField {
  const RequiredCheckboxField.pure({bool value = false}) : super.pure(isRequired: true, value: value);
  const RequiredCheckboxField.dirty({bool value = false}) : super.dirty(isRequired: true, value: value);
  const RequiredCheckboxField.withError({required super.error, super.value}) : super.withError(isRequired: true);
}

class OptionalCheckboxField extends CheckboxField {
  const OptionalCheckboxField.pure({bool value = false}) : super.pure(isRequired: false, value: value);
  const OptionalCheckboxField.dirty({bool value = false}) : super.dirty(isRequired: false, value: value);
  const OptionalCheckboxField.withError({required super.error, super.value}) : super.withError(isRequired: false);
}
