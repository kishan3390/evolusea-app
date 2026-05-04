import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/password_field.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_form_cubit.dart';

class PasswordValidationMessages extends GenericPasswordFieldErrorMessages {
  const PasswordValidationMessages();

  @override
  Map<Type, ErrorMessageGetter> get messageGetters => <Type, ErrorMessageGetter>{
    ...super.messageGetters,
    IncorrectPassword: getIncorrectPasswordMessage,
    FieldIsEmpty: getFieldIsEmptyMessage,
    TooShortPassword: getTooShortPasswordMessage,
  };

  String getIncorrectPasswordMessage() =>
      FAuthenticationStrings.current.incorrect_password_message;

  String getTooShortPasswordMessage() =>
      FAuthenticationStrings.current.password_too_short_validation_message;

  @override
  String getFieldIsEmptyMessage() =>
      FAuthenticationStrings.current.password_empty_validation_message;
}
