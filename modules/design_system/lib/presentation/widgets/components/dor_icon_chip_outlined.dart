import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DorIconChipOutlined extends StatelessWidget {
  const DorIconChipOutlined({
    required this.icon,
    required this.title,
  });

  final String icon;
  final String title;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: context.spacing.xs, vertical: context.spacing.xxs),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(
        context.designSystem.radiusFull,
      ),
      border: Border.all(
        color: context.colors.primary.shade60,
        width: 1,
      ),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SvgPicture.asset(
          icon,
          width: 16,
          height: 16,
          excludeFromSemantics: true,
          colorFilter: ColorFilter.mode(
            context.colors.primary,
            BlendMode.srcIn,
          ),
        ),
        SizedBox(width: context.spacing.xxs),
        Text(
          title,
          style: context.typography.bodySmall.colored(
            context.colors.primary,
          ),
        ),
      ],
    ),
  );
}
