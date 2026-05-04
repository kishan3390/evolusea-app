import 'dart:io';

import 'package:core/domain/enums/path_status.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_button.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/utils/path_status_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PathListTile extends HookWidget {
  PathListTile({
    required this.onTap,
    required this.title,
    required this.status,
    this.enabled = true,
    this.onCompletePressed,
    this.onRestorePressed,
    this.trailing,
    this.checked,
    super.key,
  });

  final String title;
  final VoidCallback onTap;
  final Future<void> Function()? onCompletePressed;
  final Future<void> Function()? onRestorePressed;
  final PathStatus status;
  final Widget? trailing;
  final bool enabled;
  final bool? checked;

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool> isLoading = useState(false);
    final String actionLabel = status == PathStatus.completed
        ? DesignSystemStrings.current.path_action_restore_label
        : DesignSystemStrings.current.path_action_complete_label;

    final Future<void> Function() onIconPressed = () async {
      isLoading.value = true;
      try {
        if (status == PathStatus.completed && onRestorePressed != null) {
          await onRestorePressed!();
        } else if (onCompletePressed != null) {
          await onCompletePressed!();
        }
      } finally {
        isLoading.value = false;
      }
    };
    return Semantics(
      onTap: onTap,
      button: trailing == null ? true : null,
      checked: checked,
      label: title,
      value: status.label,
      enabled: !isLoading.value && enabled,
      onTapHint: trailing != null
          ? null
          : Platform.isAndroid
          ? DesignSystemStrings.current.path_item_tap_hint
          : null,
      hint: trailing != null
          ? null
          : Platform.isIOS
          ? DesignSystemStrings.current.path_item_tap_hint
          : null,
      customSemanticsActions: trailing == null
          ? <CustomSemanticsAction, VoidCallback>{
              CustomSemanticsAction(label: actionLabel): onIconPressed,
            }
          : null,
      excludeSemantics: true,
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(context.designSystem.radiusM),
          border: Border.all(
            color: (isLoading.value || !enabled)
                ? status.iconColor(context).withValues(alpha: 0.4)
                : status.iconColor(context),
            width: 0.5,
          ),
        ),
        child: Column(
          children: <Widget>[
            Material(
              borderRadius: BorderRadius.all(Radius.circular(context.designSystem.radiusM)),
              color: context.colors.neutral.shade99,
              child: InkWell(
                onTap: (isLoading.value || !enabled) ? null : onTap,
                borderRadius: BorderRadius.all(Radius.circular(context.designSystem.radiusM)),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Ink(
                        decoration: BoxDecoration(
                          color: (isLoading.value || !enabled)
                              ? status.backgroundColor(context).withValues(alpha: 0.4)
                              : status.backgroundColor(context),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(context.designSystem.radiusM),
                            bottomLeft: Radius.circular(context.designSystem.radiusM),
                          ),
                        ),
                        child: Padding(padding: EdgeInsets.all(context.spacing.s),
                        child: SvgPicture.asset(
                          status.icon,
                          height: context.spacing.ml,
                          width: context.spacing.ml,
                          fit: BoxFit.contain,
                          colorFilter: ColorFilter.mode(
                            (isLoading.value || !enabled)
                                ? status.iconColor(context).withValues(alpha: 0.4)
                                : status.iconColor(context),
                            BlendMode.srcIn,),
                          excludeFromSemantics: true,
                          ),
                        ),
                      ),
                      VerticalDivider(
                        width: 0.5,
                        thickness: 0.5,
                        color: (isLoading.value || !enabled)
                            ? status.iconColor(context).withValues(alpha: 0.4)
                            : status.iconColor(context),
                      ),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: context.spacing.s,
                            vertical: context.spacing.xs,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              Expanded(
                                child: Text(
                                  title,
                                  style: context.typography.labelLarge.colored(
                                    (isLoading.value || !enabled)
                                        ? context.colors.secondary.shade40.withValues(alpha: 0.4)
                                        : context.colors.neutral.shade0,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (trailing == null) ...<Widget>[
                                DorIconButton.outlined(
                                  isLoading: isLoading.value,
                                  icon: status == PathStatus.completed
                                      ? Assets.images.svg.icons.restore
                                      : Assets.images.svg.icons.check,
                                  onPressed: onIconPressed,
                                  iconColor: context.colors.primary,
                                ),
                                SizedBox(width: context.spacing.s),
                              ],
                              trailing ??
                                  SvgPicture.asset(
                                    Assets.images.svg.icons.navigateNext,
                                    height: context.spacing.sm,
                                    width: context.spacing.sm,
                                    fit: BoxFit.contain,
                                    colorFilter: ColorFilter.mode(
                                      (isLoading.value || !enabled)
                                          ? context.colors.secondary.shade40.withValues(alpha: 0.4)
                                          : context.colors.primary,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
