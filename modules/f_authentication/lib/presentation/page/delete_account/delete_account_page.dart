import 'package:core/utils/do_nothing.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reauthenticate_with_provider_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:design_system/presentation/widgets/components/dor_dialog.dart';
import 'package:design_system/presentation/widgets/formz_text_field.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/page/delete_account/cubit/delete_account__presentation_event.dart';
import 'package:f_authentication/presentation/page/delete_account/cubit/delete_account_cubit.dart';
import 'package:f_authentication/presentation/page/delete_account/cubit/delete_account_state.dart';
import 'package:f_authentication/presentation/page/delete_account/formz/delete_account_formz_validation_messages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class DeleteAccountPage extends HookWidget {
  final NavigationCallback onSuccess;

  const DeleteAccountPage({
    required this.onSuccess,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final DeleteAccountCubit cubit = useBloc<DeleteAccountCubit>();

    useOnStreamChange(
      cubit.presentation,
      onData: (DeleteAccountPresentationEvent event) => _listener(cubit, event, context),
    );

    useOnce(() {
      cubit.init();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          _showDeleteAccountDialog(context, cubit).then((_) {
            if (context.mounted) {
              Navigator.of(context).pop();
            }
          });
        }
      });
    });

    return const SizedBox.shrink();
  }

  void _listener(
    DeleteAccountCubit cubit,
    DeleteAccountPresentationEvent event,
    BuildContext context,
  ) => switch (event) {
    DeleteAccountDeleted() => () {
      Navigator.of(context).pop();
      onSuccess(context);
      context.showSnackBar(
        message: FAuthenticationStrings.of(context).delete_account_page_success_snackbar_message,
      );
    }(),
    DeleteAccountFailure() => context.showSnackBar(
      message: FAuthenticationStrings.of(context).delete_account_page_generic_error_message,
    ),
    DeleteAccountReauthFailure() => switch (event.exception) {
      UserMismatch() || UserNotFound() || ReauthenticationFailure() => context.showSnackBar(
        message: switch (event.exception) {
          UserMismatch() => FAuthenticationStrings.of(context).delete_account_page_user_mismatch_error_message,
          UserNotFound() ||
          ReauthenticationFailure() => FAuthenticationStrings.of(context).delete_account_page_generic_error_message,
          _ => FAuthenticationStrings.of(context).delete_account_page_generic_error_message,
        },
      ),
      ReauthenticationCanceled() => doNothing(),
    },
  };

  Future<void> _showDeleteAccountDialog(
    BuildContext context,
    DeleteAccountCubit cubit,
  ) => showAdaptiveDialog<void>(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext dialogContext) => BlocProvider<DeleteAccountCubit>.value(
      value: cubit,
      child: BlocBuilder<DeleteAccountCubit, DeleteAccountState>(
        builder: (BuildContext context, DeleteAccountState state) =>
            _DeleteAccountDialogBody(state: state, cubit: cubit),
      ),
    ),
  );
}

class _DeleteAccountDialogBody extends StatelessWidget {
  final DeleteAccountState state;
  final DeleteAccountCubit cubit;

  const _DeleteAccountDialogBody({required this.cubit, required this.state});

  @override
  Widget build(BuildContext context) {
    final FAuthenticationStrings strings = FAuthenticationStrings.of(context);
    final DeleteAccountStateLoaded loadedState = state as DeleteAccountStateLoaded;

    return PopScope(
      canPop: false,
      child: DorDialog(
        titleTextAlign: TextAlign.start,
        title: strings.delete_account_page_title,
        message: loadedState.user is EmailLoggedUser
            ? strings.delete_account_email_page_description
            : strings.delete_account_provider_page_description,
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (loadedState.user is EmailLoggedUser) ...<Widget>[
              FormzTextField<DeleteAccountCubit, DeleteAccountState>(
                label: strings.delete_account_page_input_password_name,
                hideLabelVisually: true,
                selector: (DeleteAccountState state) => (state as DeleteAccountStateLoaded).passwordField,
                enabled: loadedState.status != DeleteAccountStatus.loading,
                isPassword: true,
                onChanged: cubit.changePassword,
                validationMessages: const ConfirmPasswordGenericFieldErrorMessages(),
                autofillHints: const <String>[AutofillHints.password],
                keyboardType: TextInputType.visiblePassword,
              ),
            ],
          ],
        ),
        actions: <DorDialogAction>[
          DorDialogAction(
            onPressed: () => Navigator.of(context).pop(),
            enabled: loadedState.status != DeleteAccountStatus.loading,
            label: strings.delete_account_page_confirm_dialog_action_cancel,
          ),
          DorDialogAction(
            onPressed: () {
              FocusManager.instance.primaryFocus?.unfocus();
              cubit.deleteAccount();
            },
            label: strings.delete_account_page_button,
            isLoading: loadedState.status == DeleteAccountStatus.loading,
            enabled: !(loadedState.user is EmailLoggedUser && !loadedState.isValid),
          ),
        ],
      ),
    );
  }
}
