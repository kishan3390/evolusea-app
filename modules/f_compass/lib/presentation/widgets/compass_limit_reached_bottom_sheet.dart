import 'package:design_system/presentation/widgets/components/dor_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_compass/generated/assets.gen.dart';
import 'package:f_compass/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CompassLimitReachedBottomSheet extends HookWidget {
  final VoidCallback onGoToPaywall;

  const CompassLimitReachedBottomSheet({
    required this.onGoToPaywall,
  });

  @override
  Widget build(BuildContext context) {
    final FCompassStrings strings = FCompassStrings.of(context);

    return DorBottomSheet(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SvgPicture.asset(Assets.images.svg.icons.compass16, height: context.spacing.l),
            SizedBox(height: context.spacing.m),
            Text(
              strings.compass_limit_reached_bottom_sheet_title,
              style: context.typography.titleLarge.copyWith(color: context.colors.neutral.shade0),
            ),
            SizedBox(height: context.spacing.sm),
            Text(
              strings.compass_limit_reached_bottom_sheet_description,
              style: context.typography.bodyMedium.copyWith(color: context.colors.neutral.shade20),
            ),
            SizedBox(height: context.spacing.m),
            Padding(
              padding: EdgeInsets.symmetric(vertical: context.spacing.s),
              child: SizedBox(
                width: double.infinity,
                child: DorButton.filled(
                  text: strings.compass_limit_reached_bottom_sheet_button,
                  onPressed: () {
                    Navigator.of(context).maybePop();
                    onGoToPaywall();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
