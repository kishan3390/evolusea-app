import 'package:core/presentation/formz/fields/checkbox_field.dart';
import 'package:core/presentation/formz/fields/email_field.dart';
import 'package:core/presentation/formz/fields/password_field.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_form_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterFormCubit extends DorCubit<RegisterFormState> {
  RegisterFormCubit()
    : super(
        RegisterFormState(
          passwordField: PasswordField.pure(),
          emailField: const RequiredEmailField.pure(),
          legalDisclaimerField: const RequiredCheckboxField.pure(),
        ),
      );

  void changeEmail(String newEmail) {
    final RequiredEmailField emailField = RequiredEmailField.dirty(value: newEmail.trim());
    emit(state.copyWith(emailField: emailField));
  }

  void changePassword(String newPassword) {
    final PasswordField passwordField = PasswordField.dirty(value: newPassword);
    emit(state.copyWith(passwordField: passwordField));
  }

  void changeLegalDisclaimer(bool newValue) {
    final RequiredCheckboxField legalDisclaimerField = RequiredCheckboxField.dirty(value: newValue);
    emit(state.copyWith(legalDisclaimerField: legalDisclaimerField));
  }

  void submitForm() {
    final RequiredEmailField emailField = RequiredEmailField.dirty(value: state.emailField.value);
    final PasswordField passwordField = PasswordField.dirty(value: state.passwordField.value);
    final RequiredCheckboxField legalDisclaimerField = RequiredCheckboxField.dirty(
      value: state.legalDisclaimerField.value!,
    );
    emit(
      state.copyWith(emailField: emailField, passwordField: passwordField, legalDisclaimerField: legalDisclaimerField),
    );
  }
}
