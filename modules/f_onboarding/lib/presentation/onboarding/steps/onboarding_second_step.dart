import "package:core/domain/enums/goal.dart";
import "package:design_system/presentation/widgets/components/dor_subpage_scaffold.dart";
import "package:design_system/utils/build_context_extension.dart";
import "package:f_onboarding/generated/l10n.dart";
import "package:f_onboarding/presentation/onboarding/cubit/personal_data_onboarding_cubit.dart";
import "package:f_onboarding/presentation/onboarding/cubit/personal_data_onboarding_state.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_radio_list_tile.dart';
import 'package:design_system/utils/goal_extension.dart';

class OnboardingSecondStep extends HookWidget {
  const OnboardingSecondStep({required this.cubit, required this.state});

  final PersonalDataOnboardingCubit cubit;
  final PersonalDataOnboardingState state;

  @override
  Widget build(BuildContext context) => DorSubpageScaffold(
    contentPadding: EdgeInsetsDirectional.zero,
    scaffoldPadding: EdgeInsetsDirectional.zero,
    scrollable: false,
    appBar: AppBar(
      backgroundColor: Colors.transparent,
      title: Text(FOnboardingStrings.of(context).onboarding_page_goal_title),
      centerTitle: true,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    ),
    title: FOnboardingStrings.of(context).onboarding_page_goal_subtitle,
    content: RadioGroup<Goal>(
      onChanged: (Goal? value) => value != null ? cubit.setGoal(value) : null,
      groupValue: (state as PersonalDataOnboardingAggregateState).goal,
      child: ListView.separated(
        padding: EdgeInsetsDirectional.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          final Goal goal = Goal.values[index];
          return DorRadioIconListTile<Goal>(
            value: goal,
            onTap: () {
              cubit.setGoal(goal);
            },
            icon: goal.icon,
            title: goal.toString(),
          );
        },
        separatorBuilder: (BuildContext context, int index) => SizedBox(height: context.spacing.xs),
        itemCount: Goal.values.length,
      ),
    ),
  );
}
