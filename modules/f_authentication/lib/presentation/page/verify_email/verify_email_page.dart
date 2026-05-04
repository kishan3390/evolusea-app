import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:design_system/presentation/widgets/components/dor_dialog.dart';
import 'package:design_system/presentation/widgets/components/dor_error_box.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/page/verify_email/body/verify_email_loaded_body.dart';
import 'package:f_authentication/presentation/page/verify_email/cubit/verify_email_cubit.dart';
import 'package:f_authentication/presentation/page/verify_email/cubit/verify_email_presentation_event.dart';
import 'package:f_authentication/presentation/page/verify_email/cubit/verify_email_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class VerifyEmailPage extends HookWidget {
  final NavigationCallback onSuccess;

  final VerifyEmailType verifyEmailType;

  const VerifyEmailPage({
    required this.onSuccess,
    required this.verifyEmailType,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final VerifyEmailCubit cubit = useBloc<VerifyEmailCubit>();
    useOnStreamChange(
      cubit.presentation,
      onData: (VerifyEmailPresentationEvent event) => _listener(cubit, event, context),
    );
    final VerifyEmailState state = useBlocBuilder(cubit);
    useOnce(cubit.init);

    return switch (state) {
      VerifyEmailLoadedState() => VerifyEmailLoadedBody(
        verifyEmailType: verifyEmailType,
        refreshCountdownInSeconds: state.secondsLeftToRefresh,
        email: state.email,
        isLoading: state.isLoading,
        onSendEmailAgain: verifyEmailType == VerifyEmailType.emailVerification
            ? cubit.sendVerificationEmail
            : cubit.sendResetPasswordEmail,
        onPop: verifyEmailType == VerifyEmailType.emailVerification ? cubit.logout : context.pop,
      ),
      VerifyEmailErrorState() => DorErrorBox(onRetryPressed: () => cubit.init()),
      _ => const SizedBox.shrink(),
    };
  }

  void _listener(VerifyEmailCubit cubit, VerifyEmailPresentationEvent event, BuildContext context) => switch (event) {
    VerifyEmailEmailWasSentSnackBar() => showDialog<void>(
      context: context,
      builder: (BuildContext context) => DorDialog(
        title: FAuthenticationStrings.of(context).verify_email_page_success_dialog_title,
        message: FAuthenticationStrings.of(context).verify_email_page_success_dialog_message,
        actions: <DorDialogAction>[
          DorDialogAction(
            onPressed: context.pop,
            label: FAuthenticationStrings.of(context).verify_email_dialog_button_ok,
          ),
        ],
      ),
    ),
    VerifyEmailShowErrorSnackBar() => context.showSnackBar(
      message: switch (event.type) {
        VerifyEmailErrorType.sendingEmail => FAuthenticationStrings.of(context).verify_email_page_email_failed,
        VerifyEmailErrorType.generic => FAuthenticationStrings.of(context).verify_email_page_generic_error,
      },
    ),
    VerifyEmailGoToSuccessPage() => onSuccess(context),
    VerifyEmailLoggedOut() => context.pop(),
  };
}
