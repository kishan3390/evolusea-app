import 'package:core/utils/do_nothing.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:design_system/presentation/widgets/components/dor_snack_bar.dart';
import 'package:design_system/presentation/widgets/components/dor_subpage_scaffold.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_cubit.dart';
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_form_cubit.dart';
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_presentation_event.dart';
import 'package:f_authentication/presentation/page/change_password/cubit/change_password_state.dart';
import 'package:f_authentication/presentation/page/change_password/widget/change_password_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class ChangePasswordPage extends HookWidget {
  final NavigationCallback onSuccess;

  const ChangePasswordPage({
    required this.onSuccess,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ChangePasswordCubit cubit = useBloc<ChangePasswordCubit>();

    final ChangePasswordFormCubit formCubit = useBloc<ChangePasswordFormCubit>();
    final ChangePasswordState state = useBlocBuilder(cubit);

    useOnStreamChange(
      cubit.presentation,
      onData: (ChangePasswordPresentationEvent event) => _listener(cubit, formCubit, event, context),
    );

    final FAuthenticationStrings strings = FAuthenticationStrings.of(context);

    return DorSubpageScaffold(
      title: strings.change_password_page_title,
      subtitle: strings.change_password_page_description,
      onBackButtonPressed: state is ChangePasswordStateLoading ? doNothing : null,
      content: ChangePasswordForm(formCubit: formCubit, cubit: cubit),
    );
  }

  void _listener(
    ChangePasswordCubit cubit,
    ChangePasswordFormCubit formCubit,
    ChangePasswordPresentationEvent event,
    BuildContext context,
  ) => switch (event) {
    ChangePasswordError() => context.showSnackBar(),
    ChangePasswordWrongPassword() => formCubit.setWrongCurrentPasswordError(),
    ChangePasswordSuccess() => _onSuccess(context),
  };

  void _onSuccess(BuildContext context) {
    onSuccess(context);
    ScaffoldMessenger.of(
      context,
    ).showDorSnackBar(
      context: context,
      text: FAuthenticationStrings.of(context).change_password_page_success_snackbar_message,
    );
  }
}
