import 'package:design_system/presentation/widgets/webview/webview_page.dart';
import 'package:f_legal/generated/l10n.dart';
import 'package:f_legal/presentation/page/terms_and_conditions/cubit/terms_and_conditions_cubit.dart';
import 'package:f_legal/presentation/page/terms_and_conditions/cubit/terms_and_conditions_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class TermsAndConditionsPage extends HookWidget {
  const TermsAndConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TermsAndConditionsCubit cubit = useBloc<TermsAndConditionsCubit>();
    final TermsAndConditionsState state = useBlocBuilder(cubit);

    //TODO: Create Error Widget
    return state.termsAndConditionsUrl != null
        ? WebViewPage(
            title: FLegalStrings.of(context).terms_and_conditions_title,
            url: state.termsAndConditionsUrl!,
          )
        : const SizedBox.shrink();
  }
}
