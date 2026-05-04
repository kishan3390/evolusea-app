import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_compass/generated/assets.gen.dart';
import 'package:f_compass/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_svg/svg.dart';

class ChatComposer extends StatelessWidget {
  static const int _maxLength = 3000;
  final bool isSendButtonHidden;

  const ChatComposer({
    required this.isSendButtonHidden,
    super.key,
  });

  @override
  Widget build(BuildContext context) => Composer(
    maxLength: _maxLength,
    backgroundColor: context.colors.neutral.shade90,
    inputFillColor: context.colors.neutral.shade99,
    padding: EdgeInsets.symmetric(
      vertical: context.spacing.s,
    ),
    gap: 0,
    textColor: context.colors.neutral.shade0,
    hintColor: context.colors.neutral.shade40,
    sendIcon: Semantics(
      label: FCompassStrings.of(context).chat_send_message_button_semantics_label,
      button: true,
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.primary.shade20,
          shape: BoxShape.circle,
        ),
        padding: EdgeInsets.symmetric(
          vertical: context.spacing.xs,
          horizontal: context.spacing.s,
        ),
        child: SvgPicture.asset(
          Assets.images.svg.icons.visibilityOffsend,
          excludeFromSemantics: true,
        ),
      ),
    ),
    sendButtonHidden: isSendButtonHidden,
    sendButtonVisibilityMode: SendButtonVisibilityMode.hidden,
    hintText: FCompassStrings.of(context).chat_input_message_hint,
  );
}
