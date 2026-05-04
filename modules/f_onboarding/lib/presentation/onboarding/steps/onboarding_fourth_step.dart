import "package:design_system/presentation/widgets/components/dor_subpage_scaffold.dart";
import "package:design_system/utils/build_context_extension.dart";
import "package:f_onboarding/generated/l10n.dart";
import "package:f_onboarding/presentation/onboarding/cubit/personal_data_onboarding_cubit.dart";
import "package:f_onboarding/presentation/onboarding/cubit/personal_data_onboarding_state.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_radio_list_tile.dart';
import 'package:design_system/utils/compass_personality_extension.dart';
import 'package:core/domain/enums/compass_personality.dart';

class OnboardingFourthStep extends HookWidget {
  const OnboardingFourthStep({required this.cubit, required this.state});

  final PersonalDataOnboardingCubit cubit;
  final PersonalDataOnboardingState state;

  @override
  Widget build(BuildContext context) => DorSubpageScaffold(
    contentPadding: EdgeInsetsDirectional.zero,
    scaffoldPadding: EdgeInsetsDirectional.zero,
    scrollable: false,
    appBar: AppBar(
      backgroundColor: Colors.transparent,
      title: Text(FOnboardingStrings.of(context).onboarding_page_compass_personality_title),
      centerTitle: true,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    ),
    title: FOnboardingStrings.of(context).onboarding_page_compass_personality_subtitle,
    content: RadioGroup<CompassPersonality>(
      onChanged: (CompassPersonality? value) => value != null ? cubit.setCompassPersonality(value) : null,
      groupValue: (state as PersonalDataOnboardingAggregateState).compassPersonality,
      child: ListView.separated(
        padding: EdgeInsetsDirectional.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          final CompassPersonality personality = CompassPersonality.values[index];
          return DorRadioIconListTile<CompassPersonality>(
            value: personality,
            onTap: () {
              cubit.setCompassPersonality(personality);
            },
            icon: personality.icon,
            title: personality.description,
          );
        },
        separatorBuilder: (BuildContext context, int index) => SizedBox(height: context.spacing.xs),
        itemCount: CompassPersonality.values.length,
      ),
    ),
  );
}
