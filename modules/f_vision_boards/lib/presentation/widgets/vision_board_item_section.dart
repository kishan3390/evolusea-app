import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';

class VisionBoardItemSection extends StatelessWidget {
  const VisionBoardItemSection({
    required this.title,
    required this.child,
    this.description,
    this.buttonLabel,
    this.buttonEditLabel,
    this.onButtonPressed,
    this.padding,
    this.hideButton = false,
  });

  final String title;
  final String? description;
  final Widget? child;
  final String? buttonLabel;
  final String? buttonEditLabel;
  final VoidCallback? onButtonPressed;
  final EdgeInsets? padding;
  final bool hideButton;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Padding(
        padding: padding ?? EdgeInsets.zero,
        child: Text(title, style: context.typography.labelLarge),
      ),
      SizedBox(height: context.spacing.xs),
      child == null
          ? Padding(
              padding: padding ?? EdgeInsets.zero,
              child: Container(
                padding: EdgeInsets.all(context.spacing.sm),
                decoration: BoxDecoration(
                  color: context.colors.neutral.shade80,
                  borderRadius: BorderRadius.circular(context.designSystem.radiusL),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      description ?? '',
                      style: context.typography.bodyMedium.colored(
                        context.colors.neutral.shade20,
                      ),
                    ),
                    SizedBox(height: context.spacing.sm),
                    if (!hideButton)
                      DorButton.outlined(
                        text: buttonLabel,
                        onPressed: onButtonPressed,
                      ),
                  ],
                ),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                child!,
                SizedBox(height: context.spacing.xs),
                if (!hideButton)
                  Padding(
                    padding: padding ?? EdgeInsets.zero,
                    child: DorButton.outlined(
                      enabled: onButtonPressed != null,
                      text: buttonEditLabel,
                      onPressed: onButtonPressed,
                    ),
                  ),
              ],
            ),
    ],
  );
}
