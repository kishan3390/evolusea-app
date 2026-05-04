import 'package:d_compass/domain/model/intention.dart';
import 'package:design_system/presentation/widgets/components/dor_radio.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/style/spacing.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_compass/presentation/model/intention_ui_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class IntentionListTile extends StatelessWidget {
  const IntentionListTile({
    required this.item,
    required this.onTap,
    super.key,
  });

  final IntentionUiModel item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.designSystem.radiusM),
        border: Border.all(
          color: context.colors.secondary.shade40,
          width: 0.5,
        ),
        color: context.colors.neutral.shade99,
      ),
      child: Material(
        borderRadius: BorderRadius.circular(context.designSystem.radiusM),
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Container(
                  decoration: BoxDecoration(
                    color: context.colors.tertiary.shade95,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(context.designSystem.radiusM),
                      bottomLeft: Radius.circular(context.designSystem.radiusM),
                    ),
                  ),
                  padding: EdgeInsets.all(context.spacing.s),
                  child: SvgPicture.asset(item.icon),
                ),
                Container(
                  width: 0.5,
                  color: context.colors.secondary.shade40,
                ),
                SizedBox(width: spacing.s),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: context.spacing.xxs,
                    children: <Widget>[
                      SizedBox(height: spacing.xxs),
                      Text(
                        item.title,
                        style: context.typography.labelLarge.colored(context.colors.neutral.shade0),
                      ),
                      Text(
                        item.description,
                        style: context.typography.bodySmall.colored(context.colors.neutral.shade20),
                      ),
                      SizedBox(height: spacing.xxs),
                    ],
                  ),
                ),
                SizedBox(width: spacing.s),
                DorRadio<Intention>(value: item.intention),
                SizedBox(width: spacing.xxs),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
