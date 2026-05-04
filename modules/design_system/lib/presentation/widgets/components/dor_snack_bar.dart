import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/style/app_colors.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/style/design_system.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Extension on [ScaffoldMessengerState] to show a design system snack bar with various customization options.
///
/// The [DorSnackbarExtension] class provides a method to show a snack bar with customizable text, background color,
/// elevation, duration, and an optional close icon.
extension DorSnackbarExtension on ScaffoldMessengerState {
  /// Shows a custom snack bar with the specified properties.
  ///
  /// The [context] parameter is required and specifies the build context.
  /// The [text] parameter is required and specifies the text to display in the snack bar.
  /// The [elevation] parameter is optional and specifies the elevation of the snack bar. Defaults to [designSystem.dorSnackBarElevation].
  /// The [backgroundColor] parameter is optional and specifies the background color of the snack bar. Defaults to [colors.inverseSurface].
  /// The [showCloseIcon] parameter is optional and specifies whether to show a close icon. Defaults to [false].
  /// The [closeIconColor] parameter is optional and specifies the color of the close icon. Only used if [showCloseIcon] is [true].
  /// The [closeIcon] parameter is optional and specifies the asset path of the close icon. Only used if [showCloseIcon] is [true].
  /// The [borderRadius] parameter is optional and specifies the border radius of the snack bar. Defaults to [designSystem.dorSnackBarBorderRadius].
  /// The [duration] parameter is optional and specifies the duration the snack bar is displayed. Defaults to [Duration(seconds: 10)].
  void showDorSnackBar({
    required BuildContext context,
    required String text,
    double? elevation,
    Color? backgroundColor,
    bool showCloseIcon = false,
    Color? closeIconColor,
    String? closeIcon,
    BorderRadiusGeometry? borderRadius,
    Duration duration = const Duration(seconds: 5),
  }) {
    assert(
      ((closeIconColor != null || closeIcon != null) && showCloseIcon) || (closeIconColor == null && closeIcon == null),
      'Providing [closeIconColor] or [closeIcon] makes no sense when [showCloseIcon] is [false].',
    );
    final AppColors colors = context.colors;
    final AppTypography typography = context.typography;
    final DesignSystem designSystem = context.designSystem;
    hideCurrentSnackBar();
    showSnackBar(
      SnackBar(
        padding: EdgeInsetsDirectional.zero,
        margin: EdgeInsets.only(
          bottom: context.spacing.l + MediaQuery.of(context).padding.bottom,
          left: context.spacing.sm,
          right: context.spacing.sm,
        ),

        behavior: SnackBarBehavior.floating,
        duration: duration,
        content: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Flexible(
              child: Padding(
                padding: EdgeInsetsDirectional.all(context.spacing.sm),
                child: Text(text, style: typography.bodyMedium.colored(colors.neutral.shade100)),
              ),
            ),
            if (showCloseIcon)
              IconButton(
                onPressed: () => hideCurrentSnackBar(reason: SnackBarClosedReason.dismiss),
                icon: SvgPicture.asset(
                  closeIcon ?? Assets.images.svg.icons.close,
                  colorFilter: ColorFilter.mode(closeIconColor ?? colors.neutral.shade100, BlendMode.srcIn),
                ),
              ),
          ],
        ),
        elevation: elevation ?? designSystem.dorSnackBarElevation,
        backgroundColor: backgroundColor ?? colors.neutral.shade10,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(designSystem.dorSnackBarBorderRadius),
        ),
      ),
    );
  }
}
