import 'package:design_system/presentation/widgets/webview/webview_page.dart';
import 'package:f_legal/generated/l10n.dart';
import 'package:f_legal/presentation/page/privacy_policy/cubit/privacy_policy_cubit.dart';
import 'package:f_legal/presentation/page/privacy_policy/cubit/privacy_policy_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class PrivacyPolicyPage extends HookWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final PrivacyPolicyCubit cubit = useBloc<PrivacyPolicyCubit>();
    final PrivacyPolicyState state = useBlocBuilder(cubit);

    //TODO: Create Error Widget
    return state.privacyPolicyUrl != null
        ? WebViewPage(
            title: FLegalStrings.of(context).privacy_policy_title,
            url: state.privacyPolicyUrl!,
          )
        : const SizedBox.shrink();
  }
}
