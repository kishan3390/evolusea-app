import 'package:design_system/style/app_colors.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

/// A custom radio button widget with customizable colors.
///
/// The `DorRadio` widget allows you to customize the colors for different states
/// (active, inactive, and disabled) of the radio button.
///
/// The radio button uses the `AppColors` from the context to determine default values
/// if they are not provided.
class DorRadio<T> extends StatelessWidget {
  /// The value represented by this radio button.
  final T value;

    /// The color of the radio button when it is active (selected). Defaults to [AppColors.primary].
  final Color? activeColor;

  /// The color of the radio button when it is inactive (not selected). Defaults to [AppColors.transparent].
  final Color? inactiveColor;

  /// The color of the radio button when it is disabled. Defaults to [AppColors.neutral.withOpacity(32)].
  final Color? disabledColor;

  /// The color of the overlay when the radio button is pressed or focused. Defaults to [AppColors.primary.withOpacity(16)].
  final Color? overlayColor;

  /// Whether the radio button is enabled or disabled.
  final bool enabled;

  const DorRadio({
    required this.value,
    this.activeColor,
    this.inactiveColor,
    this.disabledColor,
    this.overlayColor,
    this.enabled = true,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;

    return Radio<T>(
      value: value,
      enabled: enabled,
      fillColor: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.disabled)) {
          return disabledColor ?? colors.neutral.shade0.withValues(alpha: 0.32);
        }
        if (states.contains(WidgetState.selected)) {
          return activeColor ?? colors.primary;
        }
        return inactiveColor ?? colors.primary;
      }),
      overlayColor: WidgetStatePropertyAll<Color>(overlayColor ?? colors.primary.withValues(alpha: 0.08)),
    );
  }
}
