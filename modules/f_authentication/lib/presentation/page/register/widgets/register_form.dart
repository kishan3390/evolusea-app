import 'package:core/presentation/formz/fields/checkbox_field.dart';
import 'package:core/presentation/formz/fields/email_field.dart';
import 'package:core/utils/input_formaters/trim_left_imput_formatter.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:d_firebase_authentication/domain/auth/model/email_password_credentials.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_checkbox.dart';
import 'package:design_system/presentation/widgets/components/dor_error_label.dart';
import 'package:design_system/presentation/widgets/components/dor_subpage_scaffold.dart';
import 'package:design_system/presentation/widgets/formz_text_field.dart';
import 'package:design_system/presentation/widgets/password_validation_rules.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/constants/legal_links.dart';
import 'package:f_authentication/presentation/page/password_validation_messages.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_cubit.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_form_cubit.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_form_state.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class RegisterForm extends HookWidget {
  final ValueChanged<EmailPasswordCredentials> onRegister;
  final NavigationCallback onGoToPrivacyPolicy;
  final NavigationCallback onGoToTermsAndConditions;
  final RegisterFormCubit formCubit;
  final RegisterCubit registerCubit;
  final RegisterState state;

  const RegisterForm({
    required this.onRegister,
    required this.onGoToPrivacyPolicy,
    required this.onGoToTermsAndConditions,
    required this.formCubit,
    required this.registerCubit,
    required this.state,
    super.key,
  });

  @override
  Widget build(BuildContext context) => BlocProvider<RegisterFormCubit>.value(
    value: formCubit,
    child: DorSubpageScaffold(
      title: FAuthenticationStrings.of(context).register_page_title,
      subtitle: FAuthenticationStrings.of(context).register_page_subtitle,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FormzTextField<RegisterFormCubit, RegisterFormState>(
            label: FAuthenticationStrings.of(context).register_page_email_field_label,
            selector: (RegisterFormState state) => state.emailField,
            onChanged: formCubit.changeEmail,
            autofillHints: const <String>[AutofillHints.email],
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validationMessages: const GenericEmailFieldErrorMessages(),
            enabled: state is! RegisterStateLoading,
            inputFormatters: <TextInputFormatter>[TrimLeftInputFormatter()],
          ),
          SizedBox(height: context.spacing.m),
          FormzTextField<RegisterFormCubit, RegisterFormState>(
            label: FAuthenticationStrings.of(context).register_page_password_field_label,
            selector: (RegisterFormState state) => state.passwordField,
            isPassword: true,
            onChanged: formCubit.changePassword,
            autofillHints: const <String>[AutofillHints.newPassword],
            keyboardType: TextInputType.visiblePassword,
            textInputAction: TextInputAction.done,
            validationMessages: const PasswordValidationMessages(),
            enabled: state is! RegisterStateLoading,
          ),
          SizedBox(height: context.spacing.sm),
          PasswordValidationRules<RegisterFormCubit, RegisterFormState>(
            selector: (RegisterFormState state) => state.passwordField,
          ),
          SizedBox(height: context.spacing.ml),
          _LegalDisclaimerCheckbox(
            state,
            onGoToPrivacyPolicy,
            onGoToTermsAndConditions,
            registerCubit,
          ),
          SizedBox(height: context.spacing.ml),
          _SubmitButton(state: state, formCubit: formCubit, onRegister: onRegister),
        ],
      ),
    ),
  );
}

class _LegalDisclaimerCheckbox extends StatelessWidget {
  final NavigationCallback onGoToPrivacyPolicy;
  final NavigationCallback onGoToTermsAndConditions;
  final RegisterState state;
  final RegisterCubit registerCubit;

  const _LegalDisclaimerCheckbox(
    this.state,
    this.onGoToPrivacyPolicy,
    this.onGoToTermsAndConditions,
    this.registerCubit,
  );

  @override
  Widget build(BuildContext context) {
    final TextStyle legalDisclaimerTextStyle = context.typography.bodyLarge.copyWith(
      color: context.colors.neutral.shade0,
    );
    final TextStyle legalDisclaimerLinkTextStyle = context.typography.labelLarge.copyWith(
      color: context.colors.neutral.shade0,
      decoration: TextDecoration.underline,
      fontWeight: FontWeight.bold,
    );
    return BlocSelector<RegisterFormCubit, RegisterFormState, RequiredCheckboxField>(
      selector: (RegisterFormState formState) => formState.legalDisclaimerField,
      builder: (BuildContext context, RequiredCheckboxField field) {
        final bool showValidationError = !field.isPure && field.error != null;
        return Column(
          children: <Widget>[
            IgnorePointer(
              ignoring: state is RegisterStateLoading,
              child: AnimatedContainer(
                padding: EdgeInsets.only(
                  right: context.spacing.sm,
                  top: context.spacing.sm,
                  bottom: context.spacing.sm,
                ),
                duration: const Duration(milliseconds: 100),
                decoration: BoxDecoration(
                  color: context.colors.neutral.shade0.withValues(alpha: 0.04),
                  borderRadius: BorderRadius.circular(context.designSystem.radiusM),
                  border: Border.all(
                    color: showValidationError ? context.colors.error : context.colors.secondary.shade40,
                  ),
                ),
                child: Row(
                  children: <Widget>[
                    DorCheckbox(
                      isChecked: field.value!,
                      color: showValidationError ? context.colors.error : context.colors.primary,
                      onChanged: (bool? newValue) =>
                          context.read<RegisterFormCubit>().changeLegalDisclaimer(newValue ?? false),
                    ),
                    Expanded(
                      child: Html(
                        data: FAuthenticationStrings.of(context).register_page_accept_legal_disclaimer(
                          LegalLinks.privacyPolicy,
                          LegalLinks.termsAndConditions,
                        ),
                        style: <String, Style>{
                          'body': Style(
                            margin: Margins.zero,
                            padding: HtmlPaddings.zero,
                            fontSize: FontSize(legalDisclaimerTextStyle.fontSize!),
                            color: legalDisclaimerTextStyle.color,
                            fontFamily: legalDisclaimerTextStyle.fontFamily,
                          ),
                          'a': Style(
                            color: legalDisclaimerLinkTextStyle.color,
                            textDecoration: TextDecoration.underline,
                            fontWeight: FontWeight.bold,
                          ),
                        },
                        onLinkTap: (String? url, _, __) {
                          if (url == LegalLinks.privacyPolicy) {
                            registerCubit.logPrivacyPolicyToAnalytics();
                            onGoToPrivacyPolicy(context);
                          } else if (url == LegalLinks.termsAndConditions) {
                            registerCubit.logTermsAndConditionsToAnalytics();
                            onGoToTermsAndConditions(context);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            showValidationError
                ? Padding(
                    padding: EdgeInsets.only(top: context.spacing.xxs),
                    child: DorErrorLabel(
                      message: FAuthenticationStrings.of(context).register_page_accept_legal_disclaimer_error_message,
                    ),
                  )
                : const SizedBox.shrink(),
          ],
        );
      },
    );
  }
}

class _SubmitButton extends HookWidget {
  final ValueChanged<EmailPasswordCredentials> onRegister;
  final RegisterState state;
  final RegisterFormCubit formCubit;

  const _SubmitButton({required this.onRegister, required this.state, required this.formCubit});

  @override
  Widget build(BuildContext context) {
    final RegisterFormCubit cubit = context.read<RegisterFormCubit>();
    final RegisterFormState formState = useBlocBuilder(cubit);
    return DorButton.filled(
      onPressed: () {
        FocusManager.instance.primaryFocus?.unfocus();
        formCubit.submitForm();
        if (formState.isValid) {
          onRegister(
            EmailPasswordCredentials(email: formState.emailField.value!, password: formState.passwordField.value!),
          );
        }
      },
      isLoading: state is RegisterStateLoading,
      text: FAuthenticationStrings.of(context).register_page_submit_button_label,
    );
  }
}
