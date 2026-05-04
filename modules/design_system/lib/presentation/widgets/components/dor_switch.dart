import 'package:design_system/style/app_colors.dart';
import 'package:design_system/style/design_system.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

/// A custom switch widget with extensive customization options.
///
/// The `DorSwitch` widget allows you to customize the colors and outline widths for different states
/// (active, inactive, focused, and disabled) of the switch.
///
/// The switch uses the `AppColors` and `DesignSystem` from the context to determine default values
/// if they are not provided.
class DorSwitch extends StatelessWidget {
  /// The current value of the switch.
  final bool value;

  /// Called when the user toggles the switch.
  final ValueChanged<bool>? onChanged;

  /// The color of the track when switch is active and enabled. Defaults to [AppColors.primary].
  final Color? activeTrackColor;

  /// The color of the thumb when switch is active and enabled. Defaults to [AppColors.onPrimary].
  final Color? activeThumbColor;

  /// The color of the thumb when switch is focused/hovered/pressed and enabled. Defaults to [AppColors.primaryContainer].
  final Color? activeFocusedThumbColor;

  /// The color of the track outline when switch is active and enabled. Defaults to [AppColors.primary].
  final Color? activeTrackOutlineColor;

  /// The color of the track when switch is active and disabled. Defaults to [AppColors.onSurfaceOpacity12].
  final Color? disabledActiveTrackColor;

  /// The color of the thumb when switch is active and disabled. Defaults to [AppColors.surface].
  final Color? disabledActiveThumbColor;

  /// The color of the track outline when switch is active and disabled. Defaults to [AppColors.onSurfaceOpacity12].
  final Color? disabledActiveTrackOutlineColor;

  /// The color of the track when switch is inactive and enabled. Defaults to [AppColors.surfaceContainerHighest].
  final Color? inactiveTrackColor;

  /// The color of the thumb when switch is inactive and enabled. Defaults to [AppColors.outline].
  final Color? inactiveThumbColor;

  /// The color of the thumb when switch is focused/hovered/pressed and enabled. Defaults to [AppColors.onSurfaceVariant].
  final Color? inactiveFocusedThumbColor;

  /// The color of the track outline when switch is inactive and enabled. Defaults to [AppColors.outline].
  final Color? inactiveTrackOutlineColor;

  /// The color of the track when switch is inactive and disabled. Defaults to [AppColors.onSurfaceOpacity12].
  final Color? disabledInactiveTrackColor;

  /// The color of the thumb when switch is inactive and disabled. Defaults to [AppColors.onSurfaceOpacity38].
  final Color? disabledInactiveThumbColor;

  /// The color of the track outline when switch is inactive and disabled. Defaults to [AppColors.onSurfaceOpacity12].
  final Color? disabledInactiveTrackOutlineColor;

  /// The width of the active track outline. Defaults to [DesignSystem.dorSwitchActiveTrackOutlineWidth].
  final double? activeTrackOutlineWidth;

  /// The width of the inactive track outline. Defaults to [DesignSystem.dorSwitchInactiveTrackOutlineWidth].
  final double? inactiveTrackOutlineWidth;

  const DorSwitch({
    required this.value,
    this.onChanged,
    this.activeTrackColor,
    this.activeThumbColor,
    this.activeFocusedThumbColor,
    this.activeTrackOutlineColor,
    this.disabledActiveTrackColor,
    this.disabledActiveThumbColor,
    this.disabledActiveTrackOutlineColor,
    this.inactiveTrackColor,
    this.inactiveThumbColor,
    this.inactiveFocusedThumbColor,
    this.inactiveTrackOutlineColor,
    this.disabledInactiveTrackColor,
    this.disabledInactiveThumbColor,
    this.disabledInactiveTrackOutlineColor,
    this.activeTrackOutlineWidth,
    this.inactiveTrackOutlineWidth,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    final DesignSystem designSystem = context.designSystem;

    return Switch(
      value: value,
      onChanged: onChanged,
      trackColor: WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          if (states.contains(WidgetState.disabled)) {
            return disabledActiveTrackColor ?? colors.neutral.shade0.withValues(alpha: 0.24);
          }
          return activeTrackColor ?? colors.primary;
        } else {
          if (states.contains(WidgetState.disabled)) {
            return disabledInactiveTrackColor ?? colors.neutral.shade100;
          }
          return inactiveTrackColor ?? colors.neutral.shade100;
        }
      }),
      thumbColor: WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          if (states.contains(WidgetState.disabled)) {
            return disabledActiveThumbColor ?? colors.neutral.shade100;
          }
          if (states.any(_focusedStates.contains)) {
            return activeFocusedThumbColor ?? colors.neutral.shade100;
          }
          return activeThumbColor ?? colors.neutral.shade100;
        } else {
          if (states.contains(WidgetState.disabled)) {
            return disabledInactiveThumbColor ?? colors.neutral.shade0.withValues(alpha: 0.24);
          }
          if (states.any(_focusedStates.contains)) {
            return inactiveFocusedThumbColor ?? colors.primary;
          }
          return inactiveThumbColor ?? colors.primary;
        }
      }),
      trackOutlineColor: WidgetStateProperty.resolveWith<Color?>((Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          if (states.contains(WidgetState.disabled)) {
            return disabledActiveTrackOutlineColor ?? colors.neutral.shade0.withValues(alpha: 0.24);
          }
          return activeTrackOutlineColor ?? colors.primary;
        } else {
          if (states.contains(WidgetState.disabled)) {
            return disabledInactiveTrackOutlineColor ?? colors.neutral.shade0.withValues(alpha: 0.24);
          }
          return inactiveTrackOutlineColor ?? colors.primary;
        }
      }),
      trackOutlineWidth: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) {
          return activeTrackOutlineWidth ?? designSystem.dorSwitchActiveTrackOutlineWidth;
        } else {
          return inactiveTrackOutlineWidth ?? designSystem.dorSwitchInactiveTrackOutlineWidth;
        }
      }),
    );
  }

  static const List<WidgetState> _focusedStates = <WidgetState>[WidgetState.focused, WidgetState.pressed];
}
