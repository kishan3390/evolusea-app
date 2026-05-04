import 'package:core/utils/navigation_callback.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/email_and_password_sign_in_error.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_cubit.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_form_cubit.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_presentation_event.dart';
import 'package:f_authentication/presentation/page/register/cubit/register_state.dart';
import 'package:f_authentication/presentation/page/register/widgets/register_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class RegisterPage extends HookWidget {
  final NavigationCallback onRegisterSuccess;
  final NavigationCallback onGoToPrivacyPolicy;
  final NavigationCallback onGoToTermsAndConditions;

  const RegisterPage({
    required this.onRegisterSuccess,
    required this.onGoToPrivacyPolicy,
    required this.onGoToTermsAndConditions,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final RegisterCubit cubit = useBloc<RegisterCubit>();
    final RegisterState state = useBlocBuilder(cubit);

    final RegisterFormCubit formCubit = useBloc<RegisterFormCubit>();

    useOnStreamChange(
      cubit.presentation,
      onData: (RegisterPresentationEvent event) => _listener(cubit, event, context),
    );

    return RegisterForm(
      onRegister: cubit.registerByEmail,
      formCubit: formCubit,
      state: state,
      onGoToPrivacyPolicy: onGoToPrivacyPolicy,
      onGoToTermsAndConditions: onGoToTermsAndConditions,
      registerCubit: cubit,
    );
  }

  void _listener(RegisterCubit cubit, RegisterPresentationEvent event, BuildContext context) => switch (event) {
    RegisterSuccess() => onRegisterSuccess(context),
    RegisterFailure(error: final EmailAndPasswordAuthenticationError error) => context.showSnackBar(
      message: error.toFormattedString(FAuthenticationStrings.of(context)),
    ),
  };
}

extension _StringsMapping on EmailAndPasswordAuthenticationError {
  String toFormattedString(FAuthenticationStrings strings) => switch (this) {
    WrongPassword() || InvalidCredentials() => strings.reauthenticate_popup_wrong_password_error_message,
    TooManyRequests() || NetworkRequestFailed() => strings.reauthenticate_popup_too_many_requests_error_message,
    EmailTaken() => strings.email_taken_error_message,
    _ => strings.reauthenticate_popup_generic_error_message,
  };
}
