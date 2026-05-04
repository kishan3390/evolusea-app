import 'package:core/utils/navigation_callback.dart';
import 'package:design_system/style/app_typography.dart';

import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/generated/l10n.dart';

class GoPremiumBanner extends StatelessWidget {
  const GoPremiumBanner({required this.onGoPremiumPressed, super.key});

  final NavigationCallback onGoPremiumPressed;

  @override
  Widget build(BuildContext context) => Material(
    color: context.colors.tertiary.shade99,
    borderRadius: BorderRadius.circular(context.designSystem.radiusSM),
    child: InkWell(
      borderRadius: BorderRadius.circular(context.designSystem.radiusSM),
      onTap: () => onGoPremiumPressed(context),
      child: Container(
        padding: EdgeInsets.all(context.spacing.s),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(context.designSystem.radiusSM),
          border: Border.all(
            color: context.colors.primary.shade60,
            width: 0.5,
          ),
        ),
        child: Row(
          children: <Widget>[
            Container(
              decoration: BoxDecoration(
                color: context.colors.tertiary.shade95,
                borderRadius: BorderRadius.circular(
                  context.designSystem.radiusSM,
                ),
              ),
              padding: EdgeInsets.all(context.spacing.xs),
              child: SvgPicture.asset(
                Assets.images.svg.icons.crystal,
              ),
            ),
            SizedBox(width: context.spacing.s),
            Expanded(
              child: RichText(
                text: TextSpan(
                  text: DesignSystemStrings.current.go_premium_banner_title,
                  style: context.typography.bodyMedium.colored(context.colors.tertiary.shade30),
                  children: <TextSpan>[
                    TextSpan(
                      text: DesignSystemStrings.current.go_premium_banner_title_bold,
                      style: context.typography.labelMedium.colored(context.colors.tertiary.shade20),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: context.spacing.s),
            SvgPicture.asset(
              Assets.images.svg.icons.navigateNext,
              width: context.spacing.sm,
              height: context.spacing.sm,
              colorFilter: ColorFilter.mode(
                context.colors.primary.shade50,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
