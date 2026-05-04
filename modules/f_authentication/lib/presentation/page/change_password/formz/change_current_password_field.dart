import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_form_cubit.dart';

class CurrentPasswordField extends GenericField<String> {
  const CurrentPasswordField.pure({super.value}) : super.pure(isRequired: true);

  const CurrentPasswordField.dirty({super.value}) : super.dirty(isRequired: true);

  const CurrentPasswordField.withError({required super.error, super.value}) : super.withError(isRequired: true);

  @override
  ValidationError? validator(String? newValue) {
    final ValidationError? error = super.validator(newValue);
    if (error != null) {
      return error;
    }
    if (newValue!.length < 8) {
      return const TooShortPassword();
    }
    return null;
  }
}
