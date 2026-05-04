import 'package:core/utils/navigation_callback.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_home/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeGoPremiumBanner extends StatelessWidget {
  const HomeGoPremiumBanner({
    required this.onGoPremiumPressed,
    super.key,
  });

  final NavigationCallback onGoPremiumPressed;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.all(context.spacing.sm),
    child: Ink(
      decoration: BoxDecoration(
        color: context.colors.tertiary.shade99,
        borderRadius: BorderRadius.circular(context.designSystem.radiusL),
      ),
      padding: EdgeInsets.all(context.spacing.sm),
      child: Column(
        children: <Widget>[
          Ink(
            decoration: BoxDecoration(
              color: context.colors.tertiary.shade95,
              borderRadius: BorderRadius.circular(context.designSystem.radiusM),
            ),
            padding: EdgeInsets.all(context.spacing.s),
            child: SvgPicture.asset(
              Assets.images.svg.icons.crystal,
              width: context.spacing.m,
              height: context.spacing.m,
              colorFilter: ColorFilter.mode(
                context.colors.tertiary.shade50,
                BlendMode.srcIn,
              ),
            ),
          ),
          SizedBox(height: context.spacing.sm),
          Text(
            FHomeStrings.of(context).home_go_premium_banner_title,
            style: context.typography.titleSmall.colored(context.colors.tertiary.shade10),
          ),
          SizedBox(height: context.spacing.xs),
          Text(
            FHomeStrings.of(context).home_go_premium_banner_body,
            style: context.typography.bodyMedium.colored(context.colors.tertiary.shade40),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.spacing.xs),
          DorButton.outlined(
            onPressed: () => onGoPremiumPressed(context),
            text: FHomeStrings.of(context).home_go_premium_banner_button,
          ),
        ],
      ),
    ),
  );
}
