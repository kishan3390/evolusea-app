import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/style/app_colors.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum _DorIconButtonMode { standard, filled, outlined, tonal }

/// A custom DoR wrapper for a standard icon button, matching design system. Supports standard, filled, tonal and outlined styles.
///
/// The `DorButton` class provides four factory constructors to create icon buttons with different styles:
/// - `DorIconButton.standard`: Creates a standard icon button.
/// - `DorIconButton.filled`: Creates a filled icon button.
/// - `DorIconButton.outlined`: Creates an outlined icon button.
/// - `DorIconButton.tonal`: Creates a tonal icon button.
class DorIconButton extends StatelessWidget {
  final _DorIconButtonMode _mode;

  /// Called when the button is tapped. If [null], puts the button in disabled state.
  final VoidCallback? onPressed;

  /// The icon to display inside the button.
  final String icon;

  /// The color of the icon.
  final Color? iconColor;

  /// The color of the icon when the button is disabled.
  final Color? disabledIconColor;

  /// The background color of the button.
  final Color? backgroundColor;

  /// The background color of the button when the button is disabled.
  final Color? disabledBackgroundColor;

  /// A semantic description of the icon.
  final String? semanticsLabel;

  /// Whether the button is loading.
  final bool isLoading;

  const DorIconButton._({
    required _DorIconButtonMode mode,
    required this.icon,
    this.onPressed,
    this.iconColor,
    this.disabledIconColor,
    this.backgroundColor,
    this.disabledBackgroundColor,
    this.semanticsLabel,
    this.isLoading = false,
  }) : _mode = mode;

  /// Creates an outlined button.
  factory DorIconButton.standard({
    required String icon,
    VoidCallback? onPressed,
    Color? iconColor,
    Color? disabledIconColor,
    String? semanticsLabel,
    bool isLoading = false,
  }) => DorIconButton._(
    mode: _DorIconButtonMode.standard,
    onPressed: onPressed,
    icon: icon,
    iconColor: iconColor,
    disabledIconColor: disabledIconColor,
    semanticsLabel: semanticsLabel,
    isLoading: isLoading,
  );

  /// Creates an outlined button.
  factory DorIconButton.filled({
    required String icon,
    VoidCallback? onPressed,
    Color? iconColor,
    Color? disabledIconColor,
    Color? backgroundColor,
    Color? disabledBackgroundColor,
    String? semanticsLabel,
    bool isLoading = false,
  }) => DorIconButton._(
    mode: _DorIconButtonMode.filled,
    onPressed: onPressed,
    icon: icon,
    iconColor: iconColor,
    disabledIconColor: disabledIconColor,
    backgroundColor: backgroundColor,
    disabledBackgroundColor: disabledBackgroundColor,
    semanticsLabel: semanticsLabel,
    isLoading: isLoading,
  );

  /// Creates an outlined button.
  factory DorIconButton.outlined({
    required String icon,
    VoidCallback? onPressed,
    Color? iconColor,
    Color? disabledIconColor,
    String? semanticsLabel,
    bool isLoading = false,
  }) => DorIconButton._(
    mode: _DorIconButtonMode.outlined,
    onPressed: onPressed,
    icon: icon,
    iconColor: iconColor,
    disabledIconColor: disabledIconColor,
    semanticsLabel: semanticsLabel,
    isLoading: isLoading,
  );

  /// Creates an outlined button.
  factory DorIconButton.tonal({
    required String icon,
    VoidCallback? onPressed,
    Color? iconColor,
    Color? disabledIconColor,
    Color? backgroundColor,
    Color? disabledBackgroundColor,
    String? semanticsLabel,
    bool isLoading = false,
  }) => DorIconButton._(
    mode: _DorIconButtonMode.tonal,
    onPressed: onPressed,
    icon: icon,
    iconColor: iconColor,
    disabledIconColor: disabledIconColor,
    backgroundColor: backgroundColor,
    disabledBackgroundColor: disabledBackgroundColor,
    semanticsLabel: semanticsLabel,
    isLoading: isLoading,
  );

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    return MergeSemantics(
      child: switch (_mode) {
        _DorIconButtonMode.standard => IconButton(
          onPressed: !isLoading ? onPressed : null,
          icon: _IconButtonContent(
            icon: icon,
            color: iconColor ?? colors.primary,
            disabledColor: disabledIconColor ?? colors.neutral.shade0.withValues(alpha: 0.32),
            isEnabled: onPressed != null,
            semanticsLabel: semanticsLabel,
            isLoading: isLoading,
          ),
        ),
        _DorIconButtonMode.filled => IconButton.filled(
          onPressed: !isLoading ? onPressed : null,
          icon: _IconButtonContent(
            icon: icon,
            color: iconColor ?? colors.neutral.shade100,
            disabledColor: disabledIconColor ?? colors.neutral.shade0.withValues(alpha: 0.32),
            isEnabled: onPressed != null,
            semanticsLabel: semanticsLabel,
            isLoading: isLoading,
          ),
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
              if (states.contains(WidgetState.disabled)) {
                return disabledBackgroundColor ?? colors.neutral.shade0.withValues(alpha: 0.16);
              }
              return backgroundColor ?? colors.primary.shade20;
            }),
          ),
        ),
        _DorIconButtonMode.outlined => IconButton.outlined(
          onPressed: !isLoading ? onPressed : null,
          icon: _IconButtonContent(
            icon: icon,
            color: iconColor ?? colors.primary.shade20,
            disabledColor: disabledIconColor ?? colors.neutral.shade0.withValues(alpha: 0.32),
            isEnabled: onPressed != null,
            semanticsLabel: semanticsLabel,
            isLoading: isLoading,
          ),
          style: ButtonStyle(
            side: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
              if (states.contains(WidgetState.disabled)) {
                return BorderSide(
                  color: colors.neutral.shade0.withValues(alpha: 0.16),
                  width: 1.5,
                );
              }
              return BorderSide(
                color: colors.primary.shade20,
                width: 1.5,
              );
            }),
          ),
        ),
        _DorIconButtonMode.tonal => IconButton.filledTonal(
          onPressed: !isLoading ? onPressed : null,
          icon: _IconButtonContent(
            icon: icon,
            color: iconColor ?? colors.primary.shade20,
            disabledColor: disabledIconColor ?? colors.neutral.shade0.withValues(alpha: 0.32),
            isEnabled: onPressed != null,
            semanticsLabel: semanticsLabel,
            isLoading: isLoading,
          ),
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
              if (states.contains(WidgetState.disabled)) {
                return disabledBackgroundColor ?? colors.neutral.shade0.withValues(alpha: 0.04);
              }
              return backgroundColor ?? colors.primary.withValues(alpha: 0.16);
            }),
          ),
        ),
      },
    );
  }
}

class _IconButtonContent extends StatelessWidget {
  final String icon;
  final Color color;
  final Color disabledColor;
  final bool isEnabled;
  final String? semanticsLabel;
  final bool isLoading;

  const _IconButtonContent({
    required this.icon,
    required this.color,
    required this.disabledColor,
    required this.isEnabled,
    required this.isLoading,
    this.semanticsLabel,
  });

  @override
  Widget build(BuildContext context) => Semantics(
    label: semanticsLabel,
    child: ExcludeSemantics(
      child: isLoading
          ? DorLoader(
              color: disabledColor,
            )
          : SvgPicture.asset(
              icon,
              colorFilter: ColorFilter.mode(
                isEnabled ? color : disabledColor,
                BlendMode.srcIn,
              ),
            ),
    ),
  );
}
