import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

/// A widget that displays a circular progress indicator with a customizable color.
class DorLoader extends StatelessWidget {
  /// The color of the circular progress indicator.
  /// If no color is provided, the [AppColors.primary] will be used.
  final Color? color;

  /// The size of the circular progress indicator.
  /// Defaults to the [DesignSystem.dorLoaderSize] class.
  final double? size;

  /// The width of the circular progress indicator.
  /// Defaults to the [DesignSystem.dorLoaderStrokeWidth] class.
  final double? strokeWidth;

  /// Creates a [DorLoader] widget.
  ///
  /// The [color] parameter is optional.
  const DorLoader({this.color, this.size, super.key, this.strokeWidth});

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size ?? context.designSystem.dorLoaderSize,
    child: CircularProgressIndicator(
      color: color ?? context.colors.primary,
      strokeWidth: strokeWidth ?? context.designSystem.dorLoaderStrokeWidth,
    ),
  );
}
