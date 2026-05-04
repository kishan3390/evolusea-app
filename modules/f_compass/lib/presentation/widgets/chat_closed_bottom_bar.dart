import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_compass/generated/l10n.dart';
import 'package:flutter/material.dart';

class ChatClosedBottomBar extends StatelessWidget {
  const ChatClosedBottomBar({super.key});

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: context.colors.neutral.shade90,
    child: SafeArea(
      top: false,
      right: false,
      left: false,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.spacing.sm,
          vertical: context.spacing.s,
        ),
        child: DorButton.outlined(
          text: FCompassStrings.of(context).close_chat_button,
          onPressed: () => Navigator.of(context).popUntil((Route<dynamic> route) => route.isFirst),
        ),
      ),
    ),
  );
}
