import 'package:core/generated/l10n.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:formz/formz.dart';

/// Getters can return [null] in scenarios, where the field needs to be put in an error state, but doesn't need a
/// specific error message.
typedef ErrorMessageGetter = String? Function();

abstract class DorFormzFieldErrorMessages {
  @protected
  Map<Type, ErrorMessageGetter> get messageGetters;

  const DorFormzFieldErrorMessages();
}

class GenericDorFormzFieldErrorMessages implements DorFormzFieldErrorMessages {
  const GenericDorFormzFieldErrorMessages();

  @override
  @protected
  Map<Type, ErrorMessageGetter> get messageGetters => <Type, ErrorMessageGetter>{FieldIsEmpty: getFieldIsEmptyMessage};

  String? getFieldIsEmptyMessage() => CoreStrings.current.generic_required_field_validation_field_is_empty;
}

abstract class DorFormzField<T, M extends DorFormzFieldErrorMessages> extends FormzInput<T?, ValidationError>
    with EquatableMixin {
  final ValidationError? _error;
  final bool isRequired;

  const DorFormzField.pure({required this.isRequired, T? value}) : _error = null, super.pure(value);

  const DorFormzField.dirty({required this.isRequired, T? value}) : _error = null, super.dirty(value);

  const DorFormzField.withError({required this.isRequired, required ValidationError? error, T? value})
    : _error = error,
      super.dirty(value);

  @mustCallSuper
  @override
  ValidationError? validator(T? newValue) {
    if (_error != null) {
      return _error;
    }
    if (isRequired) {
      if (newValue == null || (newValue is String && newValue.isEmpty)) {
        return const FieldIsEmpty();
      }
    }
    return null;
  }

  String? getValidationErrorMessage(M messages) => isPure ? null : messages.messageGetters[error.runtimeType]?.call();

  @override
  List<Object?> get props => <Object?>[value, isPure, _error];
}

abstract class GenericField<T> extends DorFormzField<T, GenericDorFormzFieldErrorMessages> {
  const GenericField.pure({required super.isRequired, super.value}) : super.pure();

  const GenericField.dirty({required super.isRequired, super.value}) : super.dirty();

  const GenericField.withError({required super.isRequired, required ValidationError super.error, super.value})
    : super.withError();
}

class RequiredGenericField<T> extends GenericField<T> {
  const RequiredGenericField.pure({super.value}) : super.pure(isRequired: true);
  const RequiredGenericField.dirty({super.value}) : super.dirty(isRequired: true);
  const RequiredGenericField.withError({required super.error, super.value}) : super.withError(isRequired: true);
}

class OptionalGenericField<T> extends GenericField<T> {
  const OptionalGenericField.pure({super.value}) : super.pure(isRequired: false);
  const OptionalGenericField.dirty({super.value}) : super.dirty(isRequired: false);
  const OptionalGenericField.withError({required super.error, super.value}) : super.withError(isRequired: false);
}
