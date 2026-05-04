import 'package:d_compass/domain/model/topic.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_radio.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_compass/presentation/model/topic_ui_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TopicListTile extends StatelessWidget {
  const TopicListTile({
    required this.item,
    required this.onTap,
    this.onDisabledActionPressed,
    this.enabled = false,
    super.key,
  });

  final TopicUiModel item;
  final VoidCallback onTap;
  final VoidCallback? onDisabledActionPressed;
  final bool enabled;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.designSystem.radiusM),
        border: Border.all(
          color: _borderColor(context),
          width: 0.5,
        ),
        color: context.colors.neutral.shade99,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(context.designSystem.radiusM),
        child: InkWell(
          onTap: enabled ? onTap : null,
          child: Column(
            children: <Widget>[
              Row(
                // Center all children vertically within the tallest child (icon container).
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Container(
                    decoration: BoxDecoration(
                      color: _iconBackgroundColor(context),
                      borderRadius: enabled
                          ? BorderRadius.only(
                              topLeft: Radius.circular(context.designSystem.radiusM),
                              bottomLeft: Radius.circular(context.designSystem.radiusM),
                            )
                          : null,
                    ),
                    padding: EdgeInsets.all(context.spacing.s),
                    child: SvgPicture.asset(
                      width: 32,
                      height: 32,
                      item.icon,
                      colorFilter: ColorFilter.mode(_iconColor(context), BlendMode.srcIn),
                    ),
                  ),
                  Container(
                    width: 0.5,
                    color: _borderColor(context),
                  ),
                  SizedBox(width: context.spacing.s),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        item.title,
                        style: context.typography.labelLarge.colored(_titleColor(context)),
                      ),
                    ),
                  ),
                  SizedBox(width: context.spacing.s),
                  // Ensure radio is also vertically centered.
                  DorRadio<Topic>(value: item.topic, enabled: enabled),
                  SizedBox(width: context.spacing.xxs),
                ],
              ),
              if (!enabled && item.disabledDescription != null)
                _DisabledContent(item: item, onDisabledActionPressed: onDisabledActionPressed),
            ],
          ),
        ),
      ),
    ),
  );

  Color _borderColor(BuildContext context) =>
      enabled ? context.colors.secondary.shade40 : context.colors.neutral.shade0.withValues(alpha: 0.16);

  Color _iconBackgroundColor(BuildContext context) =>
      enabled ? context.colors.tertiary.shade95 : context.colors.tertiary.withValues(alpha: 0.08);

  Color _iconColor(BuildContext context) =>
      enabled ? context.colors.tertiary.shade50 : context.colors.tertiary.withValues(alpha: 0.32);

  Color _titleColor(BuildContext context) =>
      enabled ? context.colors.neutral.shade0 : context.colors.neutral.shade0.withValues(alpha: 0.32);
}

class _DisabledContent extends StatelessWidget {
  final TopicUiModel item;
  final VoidCallback? onDisabledActionPressed;

  const _DisabledContent({
    required this.item,
    required this.onDisabledActionPressed,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.only(
      left: context.spacing.sm,
      top: context.spacing.sm,
      bottom: context.spacing.sm,
      right: context.spacing.xxs,
    ),
    decoration: BoxDecoration(
      color: context.colors.neutral.shade0.withValues(alpha: 0.04),
      borderRadius: BorderRadius.vertical(
        bottom: Radius.circular(context.designSystem.radiusM),
      ),
    ),
    child: Row(
      spacing: context.spacing.xs,
      children: <Widget>[
        Expanded(
          child: Text(
            item.disabledDescription!,
            style: context.typography.bodyMedium.colored(context.colors.neutral.shade20),
          ),
        ),
        if (item.disabledActionTitle != null)
          DorButton.text(
            text: item.disabledActionTitle!,
            isUnderlined: true,
            textStyle: context.typography.labelLarge.colored(context.colors.primary.shade20),
            onPressed: onDisabledActionPressed,
          ),
      ],
    ),
  );
}
