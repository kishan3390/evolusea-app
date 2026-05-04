import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

class DorRoundedContainer extends StatelessWidget {
  const DorRoundedContainer({required this.child, this.backgroundColor, this.padding, super.key});

  final Widget child;
  final Color? backgroundColor;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: backgroundColor ?? context.colors.neutral.shade90,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(context.designSystem.radiusM),
        topRight: Radius.circular(context.designSystem.radiusM),
      ),
    ),
    child: Padding(
      padding:
          padding ??
          EdgeInsets.only(
            left: context.spacing.sm,
            right: context.spacing.sm,
            top: context.spacing.m,
          ),
      child: child,
    ),
  );
}
