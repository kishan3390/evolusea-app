import 'package:core/presentation/formz/fields/email_field.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:f_authentication/presentation/page/login/cubit/login_form_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginFormCubit extends DorCubit<LoginFormState> {
  LoginFormCubit()
    : super(
        const LoginFormState(passwordField: RequiredGenericField<String>.pure(), emailField: RequiredEmailField.pure()),
      );

  void submitForm() {
    final RequiredEmailField emailField = RequiredEmailField.dirty(value: state.emailField.value);
    final RequiredGenericField<String> passwordField = RequiredGenericField<String>.dirty(
      value: state.passwordField.value,
    );
    emit(state.copyWith(emailField: emailField, passwordField: passwordField));
  }

  void changeEmail(String newEmail) {
    final RequiredEmailField emailField = RequiredEmailField.dirty(value: newEmail.trim());
    emit(state.copyWith(emailField: emailField));
  }

  void changePassword(String newPassword) {
    final RequiredGenericField<String> passwordField = RequiredGenericField<String>.dirty(value: newPassword);
    emit(state.copyWith(passwordField: passwordField));
  }
}
