import 'package:core/utils/navigation_callback.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reset_password_exception.dart';
import 'package:design_system/presentation/widgets/components/dor_subpage_scaffold.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/page/login/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:f_authentication/presentation/page/login/forgot_password/cubit/forgot_password_presentation_event.dart';
import 'package:f_authentication/presentation/page/login/forgot_password/cubit/forgot_password_state.dart';
import 'package:f_authentication/presentation/page/login/forgot_password/widgets/forgot_password_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class ForgotPasswordPage extends HookWidget {
  final NavigationCallback onLinkSent;

  const ForgotPasswordPage({
    required this.onLinkSent,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ForgotPasswordCubit cubit = useBloc<ForgotPasswordCubit>();
    final ForgotPasswordState state = useBlocBuilder(cubit);
    useOnStreamChange(
      cubit.presentation,
      onData: (ForgotPasswordPresentationEvent event) => _listener(cubit, event, context),
    );

    return DorSubpageScaffold(
      title: FAuthenticationStrings.of(context).reset_password_page_header,
      subtitle: FAuthenticationStrings.of(context).reset_password_page_description,
      content: ForgotPasswordForm(onResetPassword: cubit.resetPassword, state: state),
    );
  }

  void _listener(ForgotPasswordCubit cubit, ForgotPasswordPresentationEvent event, BuildContext context) =>
      switch (event) {
        ResetPasswordLinkSentSuccess() => onLinkSent(context),
        ResetPasswordLinkSentFailure(error: final ResetPasswordError error) => context.showSnackBar(
          message: error.toFormattedString(FAuthenticationStrings.of(context)),
        ),
        ResetPasswordResendCountdownActive() => context.showSnackBar(
          message: FAuthenticationStrings.of(context).reset_password_page_error_snack_bar_message,
        ),
      };
}

extension _StringsMapping on ResetPasswordError {
  String toFormattedString(FAuthenticationStrings strings) => switch (this) {
    TooManyRequests() || NetworkRequestFailed() => strings.reset_password_too_many_requests_error_message,
    _ => strings.reset_password_generic_error_message,
  };
}
