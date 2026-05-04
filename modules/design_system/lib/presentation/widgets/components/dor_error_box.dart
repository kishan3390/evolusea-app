import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// A widget that displays an error message with optional retry functionality and an error image.
///
/// The `DorErrorBox` is designed to provide a consistent way to display error messages
/// across the application. It supports displaying a title, message, error image, and a retry button.
class DorErrorBox extends StatelessWidget {
  /// ### Usage:
  /// Use this widget to display error messages in a user-friendly and consistent manner.
  /// It is particularly useful for scenarios where retry functionality is required.
  ///
  /// Example:
  /// ```dart
  /// DorErrorBox(
  ///   title: 'Error',
  ///   message: 'An unexpected error occurred.',
  ///   onRetryPressed: () => print('Retry pressed'),
  ///   retryButtonLabel: 'Retry',
  ///   errorImage: SvgErrorImage('assets/images/error.svg'),
  /// );
  /// ```
  const DorErrorBox({
    super.key,
    this.title,
    this.message,
    this.errorImage,
    this.retryButtonLabel,
    this.onRetryPressed,
  });

  /// The title of the error box, displayed prominently at the top.
  final String? title;

  /// A detailed error message, displayed below the title.
  final String? message;

  /// An optional image to visually represent the error. Can be an SVG or raster image.
  final ErrorImage? errorImage;

  /// The label for the retry button. Defaults to a localized string if not provided.
  final String? retryButtonLabel;

  /// A callback triggered when the retry button is pressed. If `null`, the button is not displayed.
  final VoidCallback? onRetryPressed;

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        switch (errorImage) {
          SvgErrorImage(path: final String path) => SvgPicture.asset(
            path,
            excludeFromSemantics: true,
          ),
          RasterErrorImage(assetGenImage: final AssetGenImage assetGenImage) => assetGenImage.image(
            excludeFromSemantics: true,
          ),
          null => const SizedBox.shrink(),
        },
        if (title != null)
          Padding(
            padding: EdgeInsetsDirectional.symmetric(
              vertical: context.designSystem.dorErrorBoxVerticalPadding,
              horizontal: context.designSystem.dorErrorBoxHorizontalPadding,
            ),
            child: Text(textAlign: TextAlign.center, title!, style: context.typography.titleMedium),
          ),
        if (message != null)
          Padding(
            padding: EdgeInsetsDirectional.symmetric(
              vertical: context.designSystem.dorErrorBoxVerticalPadding,
              horizontal: context.designSystem.dorErrorBoxHorizontalPadding,
            ),
            child: Text(textAlign: TextAlign.center, message!, style: context.typography.bodySmall),
          ),
        if (message == null && title == null && errorImage == null)
          Padding(
            padding: EdgeInsetsDirectional.symmetric(
              vertical: context.designSystem.dorErrorBoxVerticalPadding,
              horizontal: context.designSystem.dorErrorBoxHorizontalPadding,
            ),
            child: Text(
              textAlign: TextAlign.center,
              DesignSystemStrings.of(context).dor_error_box_message,
              style: context.typography.bodyMedium,
            ),
          ),
        SizedBox(height: context.spacing.sm),
        if (onRetryPressed != null)
          Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: context.designSystem.dorErrorBoxHorizontalPadding,
            ),
            child: DorButton.outlined(
              onPressed: onRetryPressed,
              text: retryButtonLabel ?? DesignSystemStrings.of(context).dor_error_box_retry_button_label,
            ),
          ),
      ],
    ),
  );
}

/// The `ErrorImage` class is a sealed class with two implementations:
/// - `SvgErrorImage`: Represents an SVG image.
/// - `RasterErrorImage`: Represents a raster image.
/// This allows for flexible error image handling in the `DorErrorBox` widget.
sealed class ErrorImage {
  const ErrorImage();
}

class SvgErrorImage extends ErrorImage {
  /// Represents the file path of the SVG image to be displayed.
  final String path;

  const SvgErrorImage(this.path);
}

class RasterErrorImage extends ErrorImage {
  /// Represents the raster image to be displayed, wrapped in an `AssetGenImage` for asset management.
  final AssetGenImage assetGenImage;

  const RasterErrorImage(this.assetGenImage);
}
