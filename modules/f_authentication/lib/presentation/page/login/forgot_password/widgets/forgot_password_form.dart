import 'package:core/presentation/formz/fields/email_field.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/formz_text_field.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/page/login/forgot_password/cubit/forgot_password_form_cubit.dart';
import 'package:f_authentication/presentation/page/login/forgot_password/cubit/forgot_password_form_state.dart';
import 'package:f_authentication/presentation/page/login/forgot_password/cubit/forgot_password_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class ForgotPasswordForm extends HookWidget {
  final ValueChanged<String> onResetPassword;
  final ForgotPasswordState state;

  const ForgotPasswordForm({required this.onResetPassword, required this.state, super.key});

  @override
  Widget build(BuildContext context) {
    final ForgotPasswordFormCubit cubit = useBloc<ForgotPasswordFormCubit>();
    final ForgotPasswordFormState formState = useBlocBuilder(cubit);
    return BlocProvider<ForgotPasswordFormCubit>.value(
      value: cubit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FormzTextField<ForgotPasswordFormCubit, ForgotPasswordFormState>(
            label: FAuthenticationStrings.of(context).reset_password_page_email_field_label,
            selector: (ForgotPasswordFormState state) => state.emailField,
            onChanged: cubit.changeEmail,
            validationMessages: const GenericEmailFieldErrorMessages(),
            textInputAction: TextInputAction.send,
            onSubmitted: (String value) {
              FocusManager.instance.primaryFocus?.unfocus();
              cubit.submitForm();
              if (formState.emailField.isValid) {
                onResetPassword(formState.emailField.value!);
              }
            },
            hintText: FAuthenticationStrings.of(context).reset_password_page_email_field_hint,
          ),
          SizedBox(height: context.spacing.ml),
          _SubmitButton(onResetPassword: onResetPassword, isLoading: state == const ForgotPasswordStateLoading()),
        ],
      ),
    );
  }
}

class _SubmitButton extends HookWidget {
  final ValueChanged<String> onResetPassword;
  final bool isLoading;

  const _SubmitButton({required this.onResetPassword, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    final ForgotPasswordFormCubit cubit = context.read<ForgotPasswordFormCubit>();
    final ForgotPasswordFormState formState = useBlocBuilder(cubit);
    return DorButton.filled(
      isLoading: isLoading,
      onPressed: isLoading
          ? null
          : () {
              FocusManager.instance.primaryFocus?.unfocus();
              cubit.submitForm();
              if (formState.emailField.isValid) {
                onResetPassword(formState.emailField.value!);
              }
            },
      text: FAuthenticationStrings.of(context).reset_password_page_submit_button_label,
    );
  }
}
