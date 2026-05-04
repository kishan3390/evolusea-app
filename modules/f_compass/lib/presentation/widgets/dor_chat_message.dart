import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_compass/generated/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_svg/svg.dart';

class DorChatMessage extends StatelessWidget {
  final bool isSentByMe;
  final TextMessage message;
  final int index;
  final VoidCallback onRetryTap;
  final VoidCallback onDiscardTap;


  const DorChatMessage({
    required this.isSentByMe,
    required this.message,
    required this.index,
    required this.onDiscardTap,
    required this.onRetryTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: isSentByMe ? MainAxisAlignment.end : MainAxisAlignment.start,
    crossAxisAlignment: isSentByMe ? CrossAxisAlignment.center : CrossAxisAlignment.start,
    children: <Widget>[
      ..._buildLeading(context),
      Flexible(
        fit: FlexFit.loose,
        child: _DorSimpleChatMessage(
          message: message,
          index: index,
        ),
      ),
    ],
  );

  List<Widget> _buildLeading(BuildContext context) {
    if (isSentByMe) {
      if (message.status == MessageStatus.error) {
        return <Widget>[
          IconButton(
            onPressed: onDiscardTap,
            icon: Padding(
              padding: EdgeInsets.all(context.spacing.xxs),
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: context.spacing.s,
                  horizontal: context.spacing.xs,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: context.colors.primary.shade20,
                    width: context.designSystem.actionButtonStrokeWidth,
                  ),
                ),
                child: SvgPicture.asset(Assets.images.svg.icons.close),
              ),
            ),
          ),
          SizedBox(width: context.spacing.xxs),
          IconButton(
            onPressed: onRetryTap,
            icon: Padding(
              padding: EdgeInsets.all(context.spacing.xxs),
              child: Container(
                padding: EdgeInsets.symmetric(
                  vertical: context.spacing.s,
                  horizontal: context.spacing.xs,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: context.colors.primary.shade20,
                    width: context.designSystem.actionButtonStrokeWidth,
                  ),
                ),
                child: SvgPicture.asset(Assets.images.svg.icons.restore),
              ),
            ),
          ),
          SizedBox(width: context.spacing.xs),
        ];
      } else {
        return const <Widget>[];
      }
    } else {
      return <Widget>[
        Container(
          decoration: BoxDecoration(
            color: context.colors.tertiary.shade95,
            borderRadius: BorderRadius.circular(context.designSystem.radiusSM),
          ),
          padding: EdgeInsets.all(context.spacing.xs),
          child: SvgPicture.asset(
            excludeFromSemantics: true,
            Assets.images.svg.icons.compass16,
          ),
        ),
        SizedBox(width: context.spacing.sm),
      ];
    }
  }
}

class _DorSimpleChatMessage extends StatelessWidget {
  final TextMessage message;
  final int index;

  const _DorSimpleChatMessage({
    required this.message,
    required this.index,
  });

  @override
  Widget build(BuildContext context) => SimpleTextMessage(
    timeStyle: context.typography.bodySmall.colored(
      context.colors.neutral.shade20,
    ),
    sentTextStyle: context.typography.bodyMedium.colored(
      context.colors.neutral.shade0,
    ),
    receivedTextStyle: context.typography.bodyMedium.colored(
      context.colors.neutral.shade0,
    ),
    borderRadius: BorderRadius.circular(context.designSystem.radiusSM),
    padding: EdgeInsets.symmetric(
      vertical: context.spacing.s,
      horizontal: context.spacing.sm,
    ),
    message: message,
    index: index,
  );
}
