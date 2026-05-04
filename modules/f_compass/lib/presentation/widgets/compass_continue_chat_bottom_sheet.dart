import 'package:design_system/presentation/widgets/components/dor_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_compass/generated/assets.gen.dart';
import 'package:f_compass/generated/l10n.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CompassContinueChatBottomSheet extends HookWidget {
  final AsyncCallback onStartNewChat;
  final VoidCallback onContinueChat;

  const CompassContinueChatBottomSheet({
    required this.onStartNewChat,
    required this.onContinueChat,
  });

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool> isLoading = useState<bool>(false);

    final FCompassStrings strings = FCompassStrings.of(context);

    return DorBottomSheet(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SvgPicture.asset(Assets.images.svg.icons.compass16, height: context.spacing.l),
            SizedBox(height: context.spacing.m),
            Text(
              strings.continue_chat_bottom_sheet_title,
              style: context.typography.titleLarge.copyWith(color: context.colors.neutral.shade0),
            ),
            SizedBox(height: context.spacing.sm),
            Text(
              strings.continue_chat_bottom_sheet_description,
              style: context.typography.bodyMedium.copyWith(color: context.colors.neutral.shade20),
            ),
            SizedBox(height: context.spacing.m),
            Padding(
              padding: EdgeInsets.symmetric(vertical: context.spacing.s),
              child: Row(
                spacing: context.spacing.xs,
                children: <Widget>[
                  Expanded(
                    child: DorButton.outlined(
                      text: strings.continue_chat_bottom_sheet_start_new_button,
                      isLoading: isLoading.value,
                      enabled: !isLoading.value,
                      onPressed: () async {
                        isLoading.value = true;
                        await onStartNewChat();
                        isLoading.value = false;
                      },
                    ),
                  ),
                  Expanded(
                    child: DorButton.filled(
                      text: strings.continue_chat_bottom_sheet_continue_button,
                      enabled: !isLoading.value,
                      onPressed: () {
                        Navigator.of(context, rootNavigator: true).maybePop();
                        onContinueChat();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
