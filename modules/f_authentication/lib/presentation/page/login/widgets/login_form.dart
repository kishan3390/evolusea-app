import 'package:core/presentation/formz/fields/email_field.dart';
import 'package:core/presentation/formz/fields/password_field.dart';
import 'package:core/utils/input_formaters/trim_left_imput_formatter.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:d_firebase_authentication/domain/auth/model/email_password_credentials.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/formz_text_field.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/page/login/cubit/login_form_cubit.dart';
import 'package:f_authentication/presentation/page/login/cubit/login_form_state.dart';
import 'package:f_authentication/presentation/page/login/cubit/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class LoginForm extends HookWidget {
  final ValueChanged<EmailPasswordCredentials> onLogin;
  final NavigationCallback onGoToForgotPassword;
  final LoginFormCubit loginFormCubit;
  final LoginState state;

  const LoginForm({
    required this.onLogin,
    required this.onGoToForgotPassword,
    required this.loginFormCubit,
    required this.state,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final LoginFormState formState = useBlocBuilder(loginFormCubit);

    return BlocProvider<LoginFormCubit>.value(
      value: loginFormCubit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FormzTextField<LoginFormCubit, LoginFormState>(
            label: FAuthenticationStrings.of(context).login_page_email_field_label,
            selector: (LoginFormState state) => state.emailField,
            onChanged: loginFormCubit.changeEmail,
            enabled: state is! LoginStateLoading,
            validationMessages: const GenericEmailFieldErrorMessages(),
            keyboardType: TextInputType.emailAddress,
            autofillHints: const <String>[AutofillHints.email],
            inputFormatters: <TextInputFormatter>[TrimLeftInputFormatter()],
            hintText: FAuthenticationStrings.of(context).login_page_email_field_hint,
          ),
          SizedBox(height: context.spacing.m),
          FormzTextField<LoginFormCubit, LoginFormState>(
            label: FAuthenticationStrings.of(context).login_page_password_field_label,
            selector: (LoginFormState state) => state.passwordField,
            onChanged: loginFormCubit.changePassword,
            validationMessages: const GenericPasswordFieldErrorMessages(),
            isPassword: true,
            enabled: state is! LoginStateLoading,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) {
              loginFormCubit.submitForm();
              if (formState.isValid) {
                onLogin(
                  EmailPasswordCredentials(
                    email: formState.emailField.value!,
                    password: formState.passwordField.value!,
                  ),
                );
              }
            },
            keyboardType: TextInputType.visiblePassword,
            autofillHints: const <String>[AutofillHints.password],
            hintText: FAuthenticationStrings.of(context).login_page_password_field_hint,
          ),
          SizedBox(height: context.spacing.xs),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: DorButton.text(
              isUnderlined: true,
              text: FAuthenticationStrings.of(context).login_page_reset_password_description,
              onPressed: state is! LoginStateLoading ? () => onGoToForgotPassword(context) : null,
            ),
          ),
          SizedBox(height: context.spacing.ml),
          _SubmitButton(onLogin: onLogin, state: state, loginFormCubit: loginFormCubit),
        ],
      ),
    );
  }
}

class _SubmitButton extends HookWidget {
  final ValueChanged<EmailPasswordCredentials> onLogin;
  final LoginState state;
  final LoginFormCubit loginFormCubit;

  const _SubmitButton({required this.onLogin, required this.state, required this.loginFormCubit});

  @override
  Widget build(BuildContext context) {
    final LoginFormCubit cubit = context.read<LoginFormCubit>();
    final LoginFormState formState = useBlocBuilder(cubit);
    return DorButton.filled(
      isLoading: state is LoginStateLoading,
      onPressed: () {
        loginFormCubit.submitForm();
        if (formState.isValid) {
          onLogin(
            EmailPasswordCredentials(email: formState.emailField.value!, password: formState.passwordField.value!),
          );
        }
      },
      text: FAuthenticationStrings.of(context).login_page_submit_button_label,
    );
  }
}
