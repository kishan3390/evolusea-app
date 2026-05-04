import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

/// A customized checkbox widget that follows the application's design system.
/// The checkbox displays a checkmark when selected, with customizable appearance
/// for both checked and unchecked states, as well as enabled and disabled states.
class DorCheckbox extends StatelessWidget {
  /// Whether the checkbox is checked.
  ///
  /// When true, a checkmark is displayed inside the checkbox.
  final bool isChecked;

  /// Called when the value of the checkbox changes.
  final ValueChanged<bool> onChanged;

  /// Whether the checkbox is disabled.
  ///
  /// When true, the checkbox cannot be interacted with and appears visually disabled.
  /// Defaults to false.
  final bool? isDisabled;

  /// Fill color when the checkbox is checked and border color when checkbox is unchecked.
  ///
  /// If null, [AppColors.primary] is used.
  final Color? color;

  /// Fill color when the checkbox is unchecked.
  ///
  /// If null, transparent color is used.
  final Color? uncheckedFillColor;

  /// Fill color when the checkbox is checked and border color when unchecked while disabled.
  ///
  /// If null, [AppColors.onSurfaceOpacity38] is used.
  final Color? disabledColor;

  /// Fill color when the checkbox is unchecked while disabled.
  ///
  /// If null, transparent color is used.
  final Color? disabledFillColor;

  /// The icon to display when the checkbox is checked.
  ///
  /// If null, a default checkmark icon is used.
  final Icon? icon;

  /// The color of the icon when the checkbox is checked.
  ///
  /// If null, [AppColors.onPrimary] is used.
  final Color? iconColor;

  /// The color of the icon when the checkbox is checked and disabled.
  ///
  /// If null, [AppColors.onSurfaceOpacity38] is used.
  final Color? disabledIconColor;

  /// The semantic label of the checkbox.
  ///
  /// This is used by screen readers to describe the checkbox's purpose.
  final String? semanticsLabel;

  const DorCheckbox({
    required this.isChecked,
    required this.onChanged,
    this.isDisabled = false,
    this.uncheckedFillColor,
    this.color,
    this.disabledColor,
    this.disabledFillColor,
    this.icon,
    this.iconColor,
    this.disabledIconColor,
    this.semanticsLabel,
    super.key,
  });

  @override
  Widget build(BuildContext context) => Semantics(
    label: semanticsLabel,
    checked: isChecked,
    enabled: isDisabled,
    child: Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: BorderRadius.all(Radius.circular(context.designSystem.dorCheckboxSplashBorderRadius)),
        onTap: isDisabled ?? false ? null : () => onChanged(!isChecked),
        child: Padding(
          padding: EdgeInsets.all(context.spacing.sm),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: _fillColor(context),
              borderRadius: BorderRadius.all(Radius.circular(context.designSystem.dorCheckboxBorderRadius)),
              border: _border(context),
            ),
            child: Visibility.maintain(
              visible: isChecked,
              child:
                  icon ??
                  SvgPicture.asset(
                    Assets.images.svg.icons.checkSmall,
                    colorFilter: _iconColor(context),
                    height: context.designSystem.dorCheckboxSize,
                    width: context.designSystem.dorCheckboxSize,
                  ),
            ),
          ),
        ),
      ),
    ),
  );

  Color _fillColor(BuildContext context) => isDisabled ?? false
      ? isChecked
            ? disabledColor ?? context.colors.neutral.shade0.withValues(alpha: 0.38)
            : disabledFillColor ?? Colors.transparent
      : isChecked
      ? color ?? context.colors.primary
      : uncheckedFillColor ?? Colors.transparent;

  Border? _border(BuildContext context) => !isChecked
      ? Border.all(
          width: context.designSystem.dorCheckboxBorderWidth,
          color: isDisabled ?? false
              ? disabledColor ?? context.colors.neutral.shade0.withValues(alpha: 0.38)
              : color ?? context.colors.primary,
        )
      : null;

  ColorFilter _iconColor(BuildContext context) => ColorFilter.mode(
    isDisabled ?? false
        ? disabledIconColor ?? context.colors.neutral.shade0.withValues(alpha: 0.38)
        : iconColor ?? context.colors.neutral.shade100,
    BlendMode.srcIn,
  );
}
