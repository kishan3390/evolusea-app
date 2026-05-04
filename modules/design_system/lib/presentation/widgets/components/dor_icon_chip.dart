import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DorIconChip extends StatelessWidget {
  const DorIconChip({
    required this.title,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.iconColor,
  });

  final String? icon;
  final String title;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: context.spacing.xs, vertical: context.spacing.xxs),
    decoration: BoxDecoration(
      color: backgroundColor ?? context.colors.secondary.shade90,
      borderRadius: BorderRadius.circular(
        context.designSystem.radiusFull,
      ),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (icon != null) ...<Widget>[
          SvgPicture.asset(
            icon!,
            width: 16,
            height: 16,
            excludeFromSemantics: true,
            colorFilter: iconColor != null
                ? ColorFilter.mode(
                    iconColor!,
                    BlendMode.srcIn,
                  )
                : null,
          ),
          SizedBox(width: context.spacing.xxs),
        ],
        Text(
          title,
          style: context.typography.bodySmall.colored(
            textColor ?? context.colors.secondary.shade30,
          ),
        ),
      ],
    ),
  );
}
