import 'package:design_system/presentation/widgets/components//dor_loader.dart';
import 'package:design_system/style/app_colors.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/style/design_system.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum _DorButtonMode { text, elevated, outlined, filled }

/// A custom DoR wrapper for a standard button, matching design system. Supports text, elevated, and outlined styles.
///
/// The `DorButton` class provides three factory constructors to create buttons with different styles:
/// - `DorButton.text`: Creates a text button.
/// - `DorButton.elevated`: Creates an elevated button.
/// - `DorButton.outlined`: Creates an outlined button.
class DorButton extends StatelessWidget {
  final _DorButtonMode _mode;

  /// Called when the button is tapped. If [null], puts the button in disabled state.
  final VoidCallback? onPressed;

  /// The text to display inside the button. Either [text] or [icon] must be provided.
  final String? text;

  /// The icon to display inside the button. Either [text] or [icon] must be provided.
  final String? icon;

  /// Whether the button is in loading state. If [true], the button is disabled and shows a loading indicator.
  final bool isLoading;

  /// The color of the text/icon when the button is active. Defaults to [AppColors.primary].
  final Color? activeContentColor;

  /// The color of the text/icon when the button is disabled. Defaults to [AppColors.onSurfaceOpacity38].
  final Color? disabledContentColor;

  /// The background color of the button when it is active. Defaults to:
  ///   - [AppColors.primaryOpacity12] for outlined button,
  ///   - [Colors.transparent] for text button,
  ///   - alpha blend of [AppColors.primaryOpacity12] and [AppColors.surfaceContainerLow] for elevated button.
  final Color? activeBackgroundColor;

  /// The background color of the button when it is disabled. Defaults to:
  ///   - [Colors.transparent] for outlined button,
  ///   - [Colors.transparent] for text button,
  ///   - [AppColors.onSurfaceOpacity12] for elevated button.
  final Color? disabledBackgroundColor;

  /// The color of the outline when the button is active. Only affects the outline button. Defaults to
  /// [AppColors.outline].
  final Color? activeOutlineColor;

  /// The color of the outline when the button is disabled. Only affects the outline button. Defaults to
  /// [AppColors.onSurfaceOpacity12].
  final Color? disabledOutlineColor;

  /// The border radius of the button. Defaults to [DesignSystem.dorButtonBorderRadius].
  final BorderRadiusGeometry? borderRadius;

  /// The elevation of the button. Only affects the elevated button. Defaults to [DesignSystem.dorButtonElevation].
  final double? elevation;

  /// Whether the text in the TextButton should be underlined. Defaults to false.
  final bool? isUnderlined;

  /// The text style of the TextButton. Defaults to [AppTypography.labelLarge].
  final TextStyle? textStyle;

  /// Whether the button is enabled. Defaults to true.
  final bool enabled;

  const DorButton._({
    required _DorButtonMode mode,
    this.onPressed,
    this.text,
    this.icon,
    this.isLoading = false,
    this.activeContentColor,
    this.disabledContentColor,
    this.activeBackgroundColor,
    this.disabledBackgroundColor,
    this.activeOutlineColor,
    this.disabledOutlineColor,
    this.borderRadius,
    this.elevation,
    this.isUnderlined = false,
    this.textStyle,
    this.enabled = true,
  }) : assert(text != null || icon != null, 'Either text or icon needs to be provided.'),
       _mode = mode;

  /// Creates a text button.
  ///
  /// The [text] or [icon] parameter must be provided.
  factory DorButton.text({
    VoidCallback? onPressed,
    String? text,
    String? icon,
    bool isLoading = false,
    Color? activeContentColor,
    Color? disabledContentColor,
    Color? activeBackgroundColor,
    Color? disabledBackgroundColor,
    BorderRadiusGeometry? borderRadius,
    bool? isUnderlined = false,
    TextStyle? textStyle,
    bool enabled = true,
  }) => DorButton._(
    mode: _DorButtonMode.text,
    onPressed: onPressed,
    text: text,
    icon: icon,
    isLoading: isLoading,
    activeContentColor: activeContentColor,
    disabledContentColor: disabledContentColor,
    activeBackgroundColor: activeBackgroundColor,
    disabledBackgroundColor: disabledBackgroundColor,
    borderRadius: borderRadius,
    isUnderlined: isUnderlined,
    textStyle: textStyle,
    enabled: enabled,
  );

  /// Creates an elevated button.
  ///
  /// The [text] or [icon] parameter must be provided.
  factory DorButton.elevated({
    VoidCallback? onPressed,
    String? text,
    String? icon,
    bool isLoading = false,
    Color? activeContentColor,
    Color? disabledContentColor,
    Color? activeBackgroundColor,
    Color? disabledBackgroundColor,
    double? elevation,
    BorderRadiusGeometry? borderRadius,
    bool enabled = true,
  }) => DorButton._(
    mode: _DorButtonMode.elevated,
    onPressed: onPressed,
    text: text,
    icon: icon,
    isLoading: isLoading,
    activeContentColor: activeContentColor,
    disabledContentColor: disabledContentColor,
    activeBackgroundColor: activeBackgroundColor,
    disabledBackgroundColor: disabledBackgroundColor,
    elevation: elevation,
    borderRadius: borderRadius,
    enabled: enabled,
  );

  /// Creates an outlined button.
  ///
  /// The [text] or [icon] parameter must be provided.
  factory DorButton.outlined({
    VoidCallback? onPressed,
    String? text,
    String? icon,
    bool isLoading = false,
    Color? activeContentColor,
    Color? disabledContentColor,
    Color? activeBackgroundColor,
    Color? disabledBackgroundColor,
    Color? activeOutlineColor,
    Color? disabledOutlineColor,
    BorderRadiusGeometry? borderRadius,
    bool enabled = true,
  }) => DorButton._(
    mode: _DorButtonMode.outlined,
    onPressed: onPressed,
    text: text,
    icon: icon,
    isLoading: isLoading,
    activeContentColor: activeContentColor,
    disabledContentColor: disabledContentColor,
    activeBackgroundColor: activeBackgroundColor,
    disabledBackgroundColor: disabledBackgroundColor,
    activeOutlineColor: activeOutlineColor,
    disabledOutlineColor: disabledOutlineColor,
    borderRadius: borderRadius,
    enabled: enabled,
  );

  /// Creates an filled button.
  ///
  /// The [text] or [icon] parameter must be provided.
  factory DorButton.filled({
    VoidCallback? onPressed,
    String? text,
    String? icon,
    bool isLoading = false,
    Color? activeContentColor,
    Color? disabledContentColor,
    Color? activeBackgroundColor,
    Color? disabledBackgroundColor,
    Color? activeOutlineColor,
    Color? disabledOutlineColor,
    BorderRadiusGeometry? borderRadius,
    bool enabled = true,
  }) => DorButton._(
    mode: _DorButtonMode.filled,
    onPressed: onPressed,
    text: text,
    icon: icon,
    isLoading: isLoading,
    activeContentColor: activeContentColor,
    disabledContentColor: disabledContentColor,
    activeBackgroundColor: activeBackgroundColor,
    disabledBackgroundColor: disabledBackgroundColor,
    activeOutlineColor: activeOutlineColor,
    disabledOutlineColor: disabledOutlineColor,
    borderRadius: borderRadius,
    enabled: enabled,
  );

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    final DesignSystem designSystem = context.designSystem;

    return switch (_mode) {
      _DorButtonMode.text => TextButton(
        onPressed: !isLoading
            ? enabled
                  ? onPressed
                  : null
            : null,
        style: ButtonStyle(
          padding: WidgetStateProperty.all(
            EdgeInsetsDirectional.symmetric(
              horizontal: designSystem.dorButtonTextPaddingHorizontal,
              vertical: designSystem.dorButtonPaddingVertical,
            ),
          ),
          backgroundColor: WidgetStateProperty.resolveWith<Color>(
            (Set<WidgetState> states) => states.contains(WidgetState.disabled)
                ? disabledBackgroundColor ?? Colors.transparent
                : activeBackgroundColor ?? Colors.transparent,
          ),
          overlayColor: WidgetStateProperty.resolveWith<Color>(
            (Set<WidgetState> states) => states.contains(WidgetState.disabled)
                ? disabledBackgroundColor ?? Colors.transparent
                : activeBackgroundColor ?? context.colors.primary.withValues(alpha: 0.04),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(designSystem.dorButtonBorderRadius),
            ),
          ),
        ),
        child: _DorButtonContent(
          enabled: !isLoading && onPressed != null && enabled,
          text: text,
          icon: icon,
          isLoading: isLoading,
          isUnderlined: isUnderlined,
          activeContentColor: activeContentColor ?? context.colors.primary.shade20,
          disabledContentColor: disabledContentColor,
          textStyle: textStyle,
        ),
      ),
      _DorButtonMode.elevated => ElevatedButton(
        onPressed: !isLoading
            ? enabled
                  ? onPressed
                  : null
            : null,
        style: ButtonStyle(
          padding: WidgetStateProperty.all(
            EdgeInsetsDirectional.symmetric(
              horizontal: designSystem.dorButtonPaddingHorizontal,
              vertical: designSystem.dorButtonPaddingVertical,
            ),
          ),
          elevation: WidgetStateProperty.resolveWith<double>(
            (Set<WidgetState> states) =>
                states.contains(WidgetState.disabled) ? 0 : elevation ?? designSystem.dorButtonElevation,
          ),
          backgroundColor: WidgetStateProperty.resolveWith<Color>(
            (Set<WidgetState> states) => states.contains(WidgetState.disabled)
                ? disabledBackgroundColor ?? colors.neutral.shade0.withValues(alpha: 0.16)
                : activeBackgroundColor ?? colors.primary.shade20,
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(designSystem.dorButtonBorderRadius),
            ),
          ),
        ),
        child: _DorButtonContent(
          enabled: !isLoading && onPressed != null && enabled,
          text: text,
          icon: icon,
          isLoading: isLoading,
          activeContentColor: activeContentColor,
          disabledContentColor: disabledContentColor,
        ),
      ),
      _DorButtonMode.outlined => OutlinedButton(
        onPressed: !isLoading
            ? enabled
                  ? onPressed
                  : null
            : null,
        style: ButtonStyle(
          padding: WidgetStateProperty.all(
            EdgeInsetsDirectional.symmetric(
              horizontal: designSystem.dorButtonPaddingHorizontal,
              vertical: designSystem.dorButtonPaddingVertical,
            ),
          ),
          backgroundColor: WidgetStateProperty.resolveWith<Color>(
            (Set<WidgetState> states) => states.contains(WidgetState.disabled)
                ? disabledBackgroundColor ?? Colors.transparent
                : activeBackgroundColor ?? Colors.transparent,
          ),
          overlayColor: WidgetStateProperty.resolveWith<Color>(
            (Set<WidgetState> states) => states.contains(WidgetState.disabled)
                ? disabledBackgroundColor ?? Colors.transparent
                : activeBackgroundColor ?? context.colors.primary.withValues(alpha: 0.04),
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(designSystem.dorButtonBorderRadius),
            ),
          ),
          side: WidgetStateProperty.resolveWith<BorderSide>(
            (Set<WidgetState> states) => BorderSide(
              color: states.contains(WidgetState.disabled)
                  ? disabledOutlineColor ?? colors.neutral.shade0.withValues(alpha: 0.16)
                  : activeOutlineColor ?? colors.primary.shade20,
            ),
          ),
        ),
        child: _DorButtonContent(
          enabled: !isLoading && onPressed != null && enabled,
          text: text,
          icon: icon,
          isLoading: isLoading,
          activeContentColor: activeContentColor ?? colors.primary.shade20,
          disabledContentColor: disabledContentColor,
        ),
      ),
      _DorButtonMode.filled => FilledButton(
        onPressed: !isLoading
            ? enabled
                  ? onPressed
                  : null
            : null,
        style: ButtonStyle(
          padding: WidgetStateProperty.all(
            EdgeInsetsDirectional.symmetric(
              horizontal: designSystem.dorButtonPaddingHorizontal,
              vertical: designSystem.dorButtonPaddingVertical,
            ),
          ),
          backgroundColor: WidgetStateProperty.resolveWith<Color>(
            (Set<WidgetState> states) => states.contains(WidgetState.disabled)
                ? disabledBackgroundColor ?? colors.neutral.shade0.withValues(alpha: 0.16)
                : activeBackgroundColor ?? colors.primary.shade20,
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(designSystem.dorButtonBorderRadius),
            ),
          ),
        ),
        child: _DorButtonContent(
          enabled: !isLoading && onPressed != null && enabled,
          text: text,
          icon: icon,
          isLoading: isLoading,
          activeContentColor: activeContentColor ?? colors.neutral.shade100,
          disabledContentColor: disabledContentColor,
        ),
      ),
    };
  }
}

class _DorButtonContent extends StatelessWidget {
  final bool enabled;
  final String? text;
  final String? icon;
  final bool? isLoading;
  final bool? isUnderlined;
  final Color? activeContentColor;
  final Color? disabledContentColor;
  final TextStyle? textStyle;

  const _DorButtonContent({
    required this.enabled,
    this.text,
    this.icon,
    this.isLoading = false,
    this.isUnderlined = false,
    this.activeContentColor,
    this.disabledContentColor,
    this.textStyle,
  }) : assert(text != null || icon != null, 'Either text or icon needs to be provided.');

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    final AppTypography typography = context.typography;
    final Color color = enabled
        ? activeContentColor ?? colors.neutral.shade100
        : disabledContentColor ?? colors.neutral.shade0.withValues(alpha: 0.38);
    final TextStyle textStyle = this.textStyle ?? typography.labelLarge.colored(color);
    return SizedBox(
      height: 24,
      child: FittedBox(
        fit: BoxFit.none,
        child: switch ((text != null, icon != null, isLoading)) {
          (_, _, true) => DorLoader(
            color: context.colors.neutral.shade0.withValues(alpha: 0.38),
            strokeWidth: context.designSystem.dorButtonLoaderStrokeWidth,
          ),
          (true, false, _) => Text(
            text!,
            style: textStyle.copyWith(
              decoration: isUnderlined! ? TextDecoration.underline : TextDecoration.none,
            ),
            textAlign: TextAlign.center,
          ),
          (false, true, _) => SvgPicture.asset(icon!, colorFilter: ColorFilter.mode(color, BlendMode.srcIn)),
          (true, true, _) => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            spacing: context.spacing.xs,
            children: <Widget>[
              SvgPicture.asset(icon!, colorFilter: ColorFilter.mode(color, BlendMode.srcIn)),
              Flexible(
                child: Text(
                  text!,
                  style: textStyle,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          (false, false, _) => throw AssertionError('Either text or icon needs to be provided.'),
        },
      ),
    );
  }
}
