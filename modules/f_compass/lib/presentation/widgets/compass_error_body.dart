import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_compass/generated/assets.gen.dart';
import 'package:f_compass/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CompassErrorBody extends StatelessWidget {
  final VoidCallback onRetry;

  const CompassErrorBody({required this.onRetry, super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      SvgPicture.asset(Assets.images.svg.icons.error),
      SizedBox(height: context.spacing.m),
      Text(
        FCompassStrings.of(context).chat_page_error_title,
        style: context.typography.titleLarge.colored(context.colors.neutral.shade0),
        textAlign: TextAlign.center,
      ),
      SizedBox(height: context.spacing.xs),
      Text(
        FCompassStrings.of(context).chat_page_error_description,
        style: context.typography.bodyLarge.colored(context.colors.neutral.shade20),
        textAlign: TextAlign.center,
      ),
      SizedBox(height: context.spacing.m),
      DorButton.filled(
        onPressed: onRetry,
        text: FCompassStrings.of(context).chat_page_error_button,
      ),
    ],
  );
}
