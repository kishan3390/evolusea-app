import 'package:core/presentation/formz/fields/email_field.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:f_authentication/presentation/page/login/forgot_password/cubit/forgot_password_form_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ForgotPasswordFormCubit extends DorCubit<ForgotPasswordFormState> {
  ForgotPasswordFormCubit() : super(const ForgotPasswordFormState(emailField: RequiredEmailField.pure()));

  void changeEmail(String newEmail) {
    final RequiredEmailField emailField = RequiredEmailField.dirty(value: newEmail);
    emit(state.copyWith(emailField: emailField));
  }

  void submitForm() {
    emit(state.copyWith(emailField: RequiredEmailField.dirty(value: state.emailField.value)));
  }
}
