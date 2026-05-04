import 'package:core/utils/do_nothing.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_button.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/assets.gen.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/apple_sign_in_button/cubit/apple_sign_in_cubit.dart';
import 'package:f_authentication/presentation/widgets/social_sign_in/apple_sign_in_button/cubit/apple_sign_in_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class AppleSignInButton extends HookWidget {
  final NavigationCallback onSuccess;
  final NavigationCallback onSuccessNewUser;

  const AppleSignInButton({
    required this.onSuccess,
    required this.onSuccessNewUser,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final AppleSignInCubit cubit = useBloc<AppleSignInCubit>();

    useBlocListener<AppleSignInCubit, AppleSignInState>(cubit, _listener);

    return DorIconButton.outlined(
      icon: Assets.images.svg.icons.apple,
      onPressed: cubit.signIn,
      semanticsLabel: FAuthenticationStrings.of(context).apple_sign_in_button_semantics_label,
    );
  }

  void _listener(AppleSignInCubit cubit, AppleSignInState state, BuildContext context) => switch (state) {
    AppleSignInSuccess() => onSuccess(context),
    AppleSignInNewUser() => onSuccessNewUser(context),
    AppleSignInFailure() => context.showSnackBar(),
    _ => doNothing(),
  };
}
