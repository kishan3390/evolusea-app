import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_onboarding/generated/assets.gen.dart';
import 'package:f_onboarding/generated/l10n.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

class OnboardingThirdStep extends StatelessWidget {
  const OnboardingThirdStep();

  @override
  Widget build(BuildContext context) => SafeArea(
    bottom: false,
    child: Column(
      spacing: context.spacing.m,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        SvgPicture.asset(
          Assets.images.svg.compass,
          height: 124,
          width: 124,
        ),
        Text(
          FOnboardingStrings.of(context).onboarding_page_third_step_title,
          style: context.typography.titleLarge,
          textAlign: TextAlign.center,
        ),
        Text(
          FOnboardingStrings.of(context).onboarding_page_third_step_description1,
          style: context.typography.bodyLarge.colored(context.colors.neutral.shade20),
          textAlign: TextAlign.center,
        ),
        Text(
          FOnboardingStrings.of(context).onboarding_page_third_step_description2,
          style: context.typography.bodyLarge.colored(context.colors.neutral.shade20),
          textAlign: TextAlign.center,
        ),
        Text(
          FOnboardingStrings.of(context).onboarding_page_third_step_description3,
          style: context.typography.bodyLarge.colored(context.colors.neutral.shade20),
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}
