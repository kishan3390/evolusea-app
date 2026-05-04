import 'package:design_system/style/app_colors.dart';
import 'package:design_system/style/design_system.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

enum _DorCardMode { filled, outlined, elevated }

/// A widget that displays a card with different styles: filled, outlined, or elevated.
///
/// The card uses the `AppColors` and `DesignSystem` from the context to determine default values for
/// the background color, border color, and border radius if they are not provided.
class DorCard extends StatelessWidget {
  /// The mode of the card, which determines its style.
  final _DorCardMode _mode;

  /// The widget to display inside the card.
  final Widget child;

  /// The background color of the card.
  /// If no color is provided, the default color from `AppColors` will be used based on the mode.
  final Color? backgroundColor;

  /// The border color of the card.
  /// If no color is provided, the default [AppColors.outlineVariant] will be used.
  final Color? borderColor;

  /// The border radius of the card.
  /// If no radius is provided, the default [DesignSystem.dorCardBorderRadius] will be used.
  final double? borderRadius;

  /// Creates a [DorCard] widget with the specified mode.
  const DorCard._({
    required _DorCardMode mode,
    required this.child,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
  }) : _mode = mode;

  /// Creates a filled [DorCard] widget.
  factory DorCard.filled({required Widget child, Color? backgroundColor, Color? borderColor, double? borderRadius}) =>
      DorCard._(
        mode: _DorCardMode.filled,
        backgroundColor: backgroundColor,
        borderColor: borderColor,
        borderRadius: borderRadius,
        child: child,
      );

  /// Creates an outlined [DorCard] widget.
  factory DorCard.outlined({required Widget child, Color? backgroundColor, Color? borderColor, double? borderRadius}) =>
      DorCard._(
        mode: _DorCardMode.outlined,
        backgroundColor: backgroundColor,
        borderColor: borderColor,
        borderRadius: borderRadius,
        child: child,
      );

  /// Creates an elevated [DorCard] widget.
  factory DorCard.elevated({required Widget child, Color? backgroundColor, Color? borderColor, double? borderRadius}) =>
      DorCard._(
        mode: _DorCardMode.elevated,
        backgroundColor: backgroundColor,
        borderColor: borderColor,
        borderRadius: borderRadius,
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    final DesignSystem designSystem = context.designSystem;

    return switch (_mode) {
      _DorCardMode.filled => Card.filled(
        color: backgroundColor ?? colors.neutral.shade70,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? designSystem.dorCardBorderRadius),
        ),
        margin: EdgeInsets.zero,
        child: child,
      ),
      _DorCardMode.outlined => Card.outlined(
        color: backgroundColor ?? colors.neutral.shade70,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? designSystem.dorCardBorderRadius),
          side: BorderSide(color: borderColor ?? colors.primary.shade70),
        ),
        margin: EdgeInsets.zero,
        child: child,
      ),
      _DorCardMode.elevated => Card(
        color: backgroundColor ?? colors.neutral.shade70,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? designSystem.dorCardBorderRadius),
          side: BorderSide(color: borderColor ?? colors.primary.shade70),
        ),
        margin: EdgeInsets.zero,
        shadowColor: colors.transparent,
        child: child,
      ),
    };
  }
}
