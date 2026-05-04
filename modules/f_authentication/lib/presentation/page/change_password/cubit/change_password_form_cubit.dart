import 'package:core/presentation/formz/fields/password_field.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_form_state.dart';
import 'package:f_authentication/presentation/page/change_password/formz/change_current_password_field.dart';
import 'package:injectable/injectable.dart';

class IncorrectPassword implements ValidationError {
  const IncorrectPassword();
}

class TooShortPassword implements ValidationError {
  const TooShortPassword();
}

@injectable
class ChangePasswordFormCubit extends DorCubit<ChangePasswordFormState> {
  ChangePasswordFormCubit()
    : super(
        ChangePasswordFormState(
          currentPasswordField: const CurrentPasswordField.pure(),
          newPasswordField: PasswordField.pure(),
        ),
      );

  void changeCurrentPassword(String newPassword) {
    final CurrentPasswordField passwordField = CurrentPasswordField.dirty(value: newPassword);
    emit(state.copyWith(currentPasswordField: passwordField));
  }

  void changeNewPassword(String newPassword) {
    final PasswordField passwordField = PasswordField.dirty(value: newPassword);
    emit(state.copyWith(newPasswordField: passwordField));
  }

  void setWrongCurrentPasswordError() {
    final CurrentPasswordField passwordField = CurrentPasswordField.withError(
      error: const IncorrectPassword(),
      value: state.currentPasswordField.value,
    );
    emit(state.copyWith(currentPasswordField: passwordField));
  }

  void invalidate() {
    emit(
      state.copyWith(
        currentPasswordField: CurrentPasswordField.dirty(value: state.currentPasswordField.value),
        newPasswordField: PasswordField.dirty(value: state.newPasswordField.value),
      ),
    );
  }
}
