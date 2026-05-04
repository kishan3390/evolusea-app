import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/style/spacing.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DorErrorLabel extends StatelessWidget {
  const DorErrorLabel({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) => Row(
    children: <Widget>[
      SvgPicture.asset(
        Assets.images.svg.icons.error,
        height: spacing.sm,
        width: spacing.sm,
        colorFilter: ColorFilter.mode(
          context.colors.error,
          BlendMode.srcIn,
        ),
      ),
      SizedBox(width: spacing.xxs),
      Text(message, style: context.typography.bodySmall.error(context)),
    ],
  );
}
