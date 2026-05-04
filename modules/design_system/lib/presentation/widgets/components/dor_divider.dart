import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

/// A customized divider that follows the application's design system.
///
/// This widget is a thin horizontal line with customizable appearance that
/// respects the app's theme and design system by default. It's commonly used
/// to separate content in lists and layouts.
///
/// By default, it uses [BuildContext.colors.outlineVariant] for color and
/// the design system's [DesignSystem.dorDividerThickness] and
/// [DesignSystem.dorDividerHeight] for the thickness and height respectively.
class DorDivider extends StatelessWidget {
  /// The color to use when painting the line.
  ///
  /// If null, [Colors.outlineVariant] is used.
  final Color? color;

  /// The thickness of the line.
  ///
  /// If null, [DesignSystem.dorDividerThickness] from the current theme's
  /// design system is used.
  final double? thickness;

  /// The height of the divider.
  ///
  /// The divider itself is always drawn as a horizontal line that is centered
  /// within the height specified by this value.
  ///
  /// If null, [DesignSystem.dorDividerHeight] from the current theme's
  /// design system is used.
  final double? height;

  /// The amount of empty space to the leading and edge of the divider.
  final double? indent;

  /// The amount of empty space to the trailing edge of the divider.
  final double? endIndent;

  const DorDivider({
    super.key,
    this.color,
    this.thickness,
    this.height,
    this.indent,
    this.endIndent,
  });

  @override
  Widget build(BuildContext context) => Divider(
    indent: indent,
    endIndent: indent,
    color: color ?? context.colors.primary.shade0.withValues(alpha: 0.08),
    thickness: thickness ?? context.designSystem.dorDividerThickness,
    height: height ?? context.designSystem.dorDividerHeight,
  );
}
