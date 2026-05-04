import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ChatConfigurationHeader extends StatelessWidget {
  const ChatConfigurationHeader({
    required this.title,
    required this.value,
    required this.icon,
    super.key,
  });

  final String title;
  final String value;
  final String icon;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Row(
      children: <Widget>[
        Expanded(
          child: Text(
            title,
            style: context.typography.bodyMedium.colored(context.colors.neutral.shade20),
          ),
        ),
        SizedBox(width: context.spacing.s),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              value,
              style: context.typography.labelMedium.colored(context.colors.neutral.shade0),
            ),
            SizedBox(width: context.spacing.xxs),
            Container(
              padding: EdgeInsets.all(context.spacing.xxs),
              decoration: BoxDecoration(
                color: context.colors.neutral.shade0.withValues(alpha: 0.04),
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                icon,
                excludeFromSemantics: true,
                width: 16,
                height: 16,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
