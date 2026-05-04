import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/formz_text_field.dart';
import 'package:design_system/presentation/widgets/password_validation_rules.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_cubit.dart';
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_form_cubit.dart';
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_form_state.dart';
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_state.dart';
import 'package:f_authentication/presentation/page/password_validation_messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class ChangePasswordForm extends HookWidget {
  final ChangePasswordFormCubit formCubit;
  final ChangePasswordCubit cubit;

  const ChangePasswordForm({required this.cubit, required this.formCubit, super.key});

  @override
  Widget build(BuildContext context) {
    final ChangePasswordState state = useBlocBuilder(cubit);
    final ChangePasswordFormState formState = useBlocBuilder(formCubit);

    final FAuthenticationStrings strings = FAuthenticationStrings.of(context);

    return BlocProvider<ChangePasswordFormCubit>.value(
      value: formCubit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FormzTextField<ChangePasswordFormCubit, ChangePasswordFormState>(
            label: strings.change_password_page_current_password_field_label,
            hintText: strings.change_password_page_current_password_field_hint,
            selector: (ChangePasswordFormState state) => state.currentPasswordField,
            isPassword: true,
            enabled: state is! ChangePasswordStateLoading,
            onChanged: formCubit.changeCurrentPassword,
            keyboardType: TextInputType.visiblePassword,
            autofillHints: const <String>[AutofillHints.password],
            textInputAction: TextInputAction.next,
            onSubmitted: (_) => FocusScope.of(context).nextFocus(),
            validationMessages: const PasswordValidationMessages(),
          ),
          SizedBox(height: context.spacing.m),
          FormzTextField<ChangePasswordFormCubit, ChangePasswordFormState>(
            label: strings.change_password_page_new_password_field_label,
            hintText: strings.change_password_page_new_password_field_hint,
            selector: (ChangePasswordFormState state) => state.newPasswordField,
            isPassword: true,
            enabled: state is! ChangePasswordStateLoading,
            onChanged: formCubit.changeNewPassword,
            keyboardType: TextInputType.visiblePassword,
            autofillHints: const <String>[AutofillHints.password],
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _onSubmitted(cubit, formCubit, formState),
            validationMessages: const PasswordValidationMessages(),
          ),
          SizedBox(height: context.spacing.xxs),
          PasswordValidationRules<ChangePasswordFormCubit, ChangePasswordFormState>(
            selector: (ChangePasswordFormState state) => state.newPasswordField,
          ),
          SizedBox(height: context.spacing.m),
          DorButton.filled(
            text: strings.change_password_page_button_save,
            isLoading: state is ChangePasswordStateLoading,
            onPressed: () => _onSubmitted(cubit, formCubit, formState),
          ),
        ],
      ),
    );
  }

  void _onSubmitted(ChangePasswordCubit cubit, ChangePasswordFormCubit formCubit, ChangePasswordFormState formState) {
    FocusManager.instance.primaryFocus?.unfocus();
    formState.isValid
        ? cubit.changePassword(formState.currentPasswordField.value!, formState.newPasswordField.value!)
        : formCubit.invalidate();
  }
}
