import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class EmptyListPlaceholder extends StatelessWidget {
  const EmptyListPlaceholder({
    required this.title,
    required this.description,
    required this.icon,
    this.padding,
    this.bottomOffset,
    this.topOffset,
    super.key,
  });

  final String title;
  final String description;
  final String icon;
  final EdgeInsets? padding;
  final double? bottomOffset;
  final double? topOffset;

  @override
  Widget build(BuildContext context) => Padding(
    padding: padding ?? EdgeInsets.symmetric(horizontal: context.spacing.m),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        if (topOffset != null) SizedBox(height: topOffset!),
        Container(
          padding: EdgeInsets.all(context.spacing.s),
          decoration: BoxDecoration(
            color: context.colors.neutral.shade70,
            borderRadius: BorderRadius.circular(context.designSystem.radiusM),
          ),
          child: SvgPicture.asset(
            icon,
            width: 32,
            height: 32,
            fit: BoxFit.contain,
            colorFilter: ColorFilter.mode(
              context.colors.neutral.shade30,
              BlendMode.srcIn,
            ),
            excludeFromSemantics: true,
          ),
        ),
        SizedBox(height: context.spacing.m),
        Text(
          title,
          style: context.typography.titleLarge.colored(context.colors.neutral.shade0),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: context.spacing.xs),
        Text(
          description,
          style: context.typography.bodyMedium.colored(context.colors.neutral.shade20),
          textAlign: TextAlign.center,
        ),
        if (bottomOffset != null) SizedBox(height: bottomOffset!),
      ],
    ),
  );
}
