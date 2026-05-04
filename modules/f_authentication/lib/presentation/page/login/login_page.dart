import 'package:core/utils/navigation_callback.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/email_and_password_sign_in_error.dart';
import 'package:design_system/presentation/widgets/components/dor_subpage_scaffold.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/page/login/cubit/login_cubit.dart';
import 'package:f_authentication/presentation/page/login/cubit/login_form_cubit.dart';
import 'package:f_authentication/presentation/page/login/cubit/login_presentation_event.dart';
import 'package:f_authentication/presentation/page/login/cubit/login_state.dart';
import 'package:f_authentication/presentation/page/login/widgets/login_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class LoginPage extends HookWidget {
  final NavigationCallback onLoginSuccess;
  final NavigationCallback onGoToForgotPassword;

  const LoginPage({
    required this.onLoginSuccess,
    required this.onGoToForgotPassword,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final LoginCubit cubit = useBloc<LoginCubit>();
    final LoginState state = useBlocBuilder(cubit);

    final LoginFormCubit formCubit = useBloc<LoginFormCubit>();

    useOnStreamChange(
      cubit.presentation,
      onData: (LoginPresentationEvent event) => _listener(cubit, event, context),
    );

    return DorSubpageScaffold(
      hideBackButton: state is LoginStateLoading,
      title: FAuthenticationStrings.of(context).login_page_title,
      subtitle: FAuthenticationStrings.of(context).login_page_subtitle,
      contentPadding: EdgeInsetsDirectional.all(context.spacing.sm),
      content: LoginForm(
        onLogin: cubit.loginByEmail,
        onGoToForgotPassword: onGoToForgotPassword,
        loginFormCubit: formCubit,
        state: state,
      ),
    );
  }

  void _listener(LoginCubit cubit, LoginPresentationEvent event, BuildContext context) {
    switch (event) {
      case LoginSuccess():
        onLoginSuccess(context);
      case LoginFailure():
        context.showSnackBar(
          message: event.error.toFormattedString(FAuthenticationStrings.of(context)),
        );
    }
  }
}

extension _StringsMapping on EmailAndPasswordAuthenticationError {
  String toFormattedString(FAuthenticationStrings strings) => switch (this) {
    WrongPassword() || InvalidCredentials() => strings.reauthenticate_popup_wrong_password_error_message,
    TooManyRequests() || NetworkRequestFailed() => strings.reauthenticate_popup_too_many_requests_error_message,
    EmailTaken() => strings.email_taken_error_message,
    _ => strings.reauthenticate_popup_generic_error_message,
  };
}
