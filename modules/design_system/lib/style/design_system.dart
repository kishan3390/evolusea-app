import 'dart:ui';

import 'package:flutter/material.dart';

/// This class serves as a container for all Design System variables that don't fit into any other theme extension,
/// so mostly stuff like bespoke widget sizing, shape definitions, etc.
///
/// Use this class by calling eg. context.designSystem or DesignSystem.of(context)
@immutable
class DesignSystem extends ThemeExtension<DesignSystem> {
  static DesignSystem of(BuildContext context) => Theme.of(context).extension<DesignSystem>()!;

  final double dorButtonBorderRadius;
  final double dorButtonPaddingHorizontal;
  final double dorButtonTextPaddingHorizontal;
  final double dorButtonPaddingVertical;
  final double dorButtonElevation;
  final double dorButtonLoaderSize;
  final double dorButtonLoaderStrokeWidth;
  final double dorNavigationBarBorderRadius;
  final double dorCheckboxBorderRadius;
  final double dorCheckboxSplashBorderRadius;
  final double dorCheckboxBorderWidth;
  final double dorCheckboxSize;
  final double dorCardBorderRadius;
  final double dorSwitchActiveTrackOutlineWidth;
  final double dorSwitchInactiveTrackOutlineWidth;

  final double dorTextFieldBorderRadius;
  final double dorTextFieldUnfocusedBorderWidth;
  final double dorTextFieldFocusedBorderWidth;

  final double dorSnackBarElevation;
  final double dorSnackBarBorderRadius;

  final double dorLoaderSize;
  final double dorLoaderStrokeWidth;
  final double actionButtonStrokeWidth;

  final double cupertinoDatePickerHeight;

  final double pageImagePlaceholderSize;

  final double dorDividerHeight;
  final double dorDividerThickness;

  final double dorErrorBoxVerticalPadding;
  final double dorErrorBoxHorizontalPadding;

  final double radiusNone;
  final double radiusXXS;
  final double radiusXS;
  final double radiusS;
  final double radiusSM;
  final double radiusM;
  final double radiusL;
  final double radiusXL;
  final double radiusXXL;
  final double radiusFull;

  final double dorButtonHeight;

  const DesignSystem({
    required this.dorButtonBorderRadius,
    required this.dorButtonElevation,
    required this.dorButtonLoaderSize,
    required this.dorButtonLoaderStrokeWidth,
    required this.dorButtonPaddingHorizontal,
    required this.dorButtonTextPaddingHorizontal,
    required this.dorButtonPaddingVertical,
    required this.dorCardBorderRadius,
    required this.dorNavigationBarBorderRadius,
    required this.dorCheckboxBorderRadius,
    required this.dorCheckboxSplashBorderRadius,
    required this.dorCheckboxBorderWidth,
    required this.dorCheckboxSize,
    required this.dorTextFieldBorderRadius,
    required this.dorTextFieldUnfocusedBorderWidth,
    required this.dorTextFieldFocusedBorderWidth,
    required this.dorSnackBarElevation,
    required this.dorSnackBarBorderRadius,
    required this.dorSwitchActiveTrackOutlineWidth,
    required this.dorSwitchInactiveTrackOutlineWidth,
    required this.dorLoaderSize,
    required this.dorLoaderStrokeWidth,
    required this.actionButtonStrokeWidth,
    required this.cupertinoDatePickerHeight,
    required this.pageImagePlaceholderSize,
    required this.dorDividerHeight,
    required this.dorDividerThickness,
    required this.dorErrorBoxVerticalPadding,
    required this.dorErrorBoxHorizontalPadding,
    required this.radiusNone,
    required this.radiusXXS,
    required this.radiusXS,
    required this.radiusS,
    required this.radiusSM,
    required this.radiusM,
    required this.radiusL,
    required this.radiusXL,
    required this.radiusXXL,
    required this.radiusFull,
    required this.dorButtonHeight,
  });

  @override
  ThemeExtension<DesignSystem> copyWith({
    double? dorButtonBorderRadius,
    double? dorButtonElevation,
    double? dorButtonLoaderSize,
    double? dorButtonLoaderStrokeWidth,
    double? dorButtonPaddingHorizontal,
    double? dorButtonTextPaddingHorizontal,
    double? dorButtonPaddingVertical,
    double? dorCardBorderRadius,
    double? dorNavigationBarBorderRadius,
    double? dorCheckboxBorderRadius,
    double? dorCheckboxSplashBorderRadius,
    double? dorCheckboxBorderWidth,
    double? dorCheckboxSize,
    double? dorTextFieldBorderRadius,
    double? dorTextFieldUnfocusedBorderWidth,
    double? dorTextFieldFocusedBorderWidth,
    double? dorSnackBarElevation,
    double? dorSnackBarBorderRadius,
    double? dorSwitchActiveTrackOutlineWidth,
    double? dorSwitchInactiveTrackOutlineWidth,
    double? dorLoaderSize,
    double? dorLoaderStrokeWidth,
    double? actionButtonStrokeWidth,
    double? cupertinoDatePickerHeight,
    double? pageImagePlaceholderSize,
    double? dorDividerHeight,
    double? dorDividerThickness,
    double? dorErrorBoxVerticalPadding,
    double? dorErrorBoxHorizontalPadding,
    double? radiusNone,
    double? radiusXXS,
    double? radiusXS,
    double? radiusS,
    double? radiusSM,
    double? radiusM,
    double? radiusL,
    double? radiusXL,
    double? radiusXXL,
    double? radiusFull,
    double? dorListTileHeight,
    double? dorButtonHeight,
  }) => DesignSystem(
    dorButtonBorderRadius: dorButtonBorderRadius ?? this.dorButtonBorderRadius,
    dorButtonElevation: dorButtonElevation ?? this.dorButtonElevation,
    dorButtonLoaderSize: dorButtonLoaderSize ?? this.dorButtonLoaderSize,
    dorButtonLoaderStrokeWidth: dorButtonLoaderStrokeWidth ?? this.dorButtonLoaderStrokeWidth,
    actionButtonStrokeWidth: actionButtonStrokeWidth ?? this.actionButtonStrokeWidth,
    dorButtonPaddingHorizontal: dorButtonPaddingHorizontal ?? this.dorButtonPaddingHorizontal,
    dorButtonTextPaddingHorizontal: dorButtonTextPaddingHorizontal ?? this.dorButtonTextPaddingHorizontal,
    dorButtonPaddingVertical: dorButtonPaddingVertical ?? this.dorButtonPaddingVertical,
    dorCardBorderRadius: dorCardBorderRadius ?? this.dorCardBorderRadius,
    dorNavigationBarBorderRadius: dorNavigationBarBorderRadius ?? this.dorNavigationBarBorderRadius,
    dorCheckboxBorderRadius: dorCheckboxBorderRadius ?? this.dorCheckboxBorderRadius,
    dorCheckboxSplashBorderRadius: dorCheckboxSplashBorderRadius ?? this.dorCheckboxSplashBorderRadius,
    dorCheckboxBorderWidth: dorButtonBorderRadius ?? this.dorCheckboxBorderWidth,
    dorCheckboxSize: dorCheckboxSize ?? this.dorCheckboxSize,
    dorTextFieldBorderRadius: dorTextFieldBorderRadius ?? this.dorTextFieldBorderRadius,
    dorTextFieldUnfocusedBorderWidth: dorTextFieldUnfocusedBorderWidth ?? this.dorTextFieldUnfocusedBorderWidth,
    dorTextFieldFocusedBorderWidth: dorTextFieldFocusedBorderWidth ?? this.dorTextFieldFocusedBorderWidth,
    dorSnackBarElevation: dorSnackBarElevation ?? this.dorSnackBarElevation,
    dorSnackBarBorderRadius: dorSnackBarBorderRadius ?? this.dorSnackBarBorderRadius,
    dorSwitchActiveTrackOutlineWidth: dorSwitchActiveTrackOutlineWidth ?? this.dorSwitchActiveTrackOutlineWidth,
    dorSwitchInactiveTrackOutlineWidth: dorSwitchInactiveTrackOutlineWidth ?? this.dorSwitchInactiveTrackOutlineWidth,
    dorLoaderSize: dorLoaderSize ?? this.dorLoaderSize,
    dorLoaderStrokeWidth: dorLoaderStrokeWidth ?? this.dorLoaderStrokeWidth,
    cupertinoDatePickerHeight: cupertinoDatePickerHeight ?? this.cupertinoDatePickerHeight,
    pageImagePlaceholderSize: pageImagePlaceholderSize ?? this.pageImagePlaceholderSize,
    dorDividerHeight: dorDividerHeight ?? this.dorDividerHeight,
    dorDividerThickness: dorDividerThickness ?? this.dorDividerHeight,
    dorErrorBoxVerticalPadding: dorErrorBoxVerticalPadding ?? this.dorErrorBoxVerticalPadding,
    dorErrorBoxHorizontalPadding: dorErrorBoxHorizontalPadding ?? this.dorErrorBoxHorizontalPadding,
    radiusNone: radiusNone ?? this.radiusNone,
    radiusXXS: radiusXXS ?? this.radiusXXS,
    radiusXS: radiusXS ?? this.radiusXS,
    radiusS: radiusS ?? this.radiusS,
    radiusSM: radiusSM ?? this.radiusSM,
    radiusM: radiusM ?? this.radiusM,
    radiusL: radiusL ?? this.radiusL,
    radiusXL: radiusXL ?? this.radiusXL,
    radiusXXL: radiusXXL ?? this.radiusXXL,
    radiusFull: radiusFull ?? this.radiusFull,
    dorButtonHeight: dorButtonHeight ?? this.dorButtonHeight,
  );

  @override
  ThemeExtension<DesignSystem> lerp(covariant ThemeExtension<DesignSystem>? other, double t) {
    if (other is! DesignSystem) {
      return this;
    }
    return DesignSystem(
      dorButtonBorderRadius: lerpDouble(dorButtonBorderRadius, other.dorButtonBorderRadius, t)!,
      dorButtonPaddingHorizontal: lerpDouble(dorButtonPaddingHorizontal, other.dorButtonPaddingHorizontal, t)!,
      dorButtonTextPaddingHorizontal: lerpDouble(
        dorButtonTextPaddingHorizontal,
        other.dorButtonTextPaddingHorizontal,
        t,
      )!,
      dorButtonPaddingVertical: lerpDouble(dorButtonPaddingVertical, other.dorButtonPaddingVertical, t)!,
      dorButtonElevation: lerpDouble(dorButtonElevation, other.dorButtonElevation, t)!,
      dorButtonLoaderSize: lerpDouble(dorButtonLoaderSize, other.dorButtonLoaderSize, t)!,
      dorButtonLoaderStrokeWidth: lerpDouble(dorButtonLoaderStrokeWidth, other.dorButtonLoaderStrokeWidth, t)!,
      actionButtonStrokeWidth: lerpDouble(actionButtonStrokeWidth, other.actionButtonStrokeWidth, t)!,
      dorCardBorderRadius: lerpDouble(dorCardBorderRadius, other.dorCardBorderRadius, t)!,
      dorNavigationBarBorderRadius: lerpDouble(dorNavigationBarBorderRadius, other.dorNavigationBarBorderRadius, t)!,
      dorCheckboxBorderRadius: lerpDouble(dorCheckboxBorderRadius, other.dorCheckboxBorderRadius, t)!,
      dorCheckboxSplashBorderRadius: lerpDouble(dorCheckboxSplashBorderRadius, other.dorCheckboxSplashBorderRadius, t)!,
      dorCheckboxBorderWidth: lerpDouble(dorCheckboxBorderWidth, other.dorCheckboxBorderWidth, t)!,
      dorCheckboxSize: lerpDouble(dorCheckboxSize, other.dorCheckboxSize, t)!,
      dorTextFieldBorderRadius: lerpDouble(dorTextFieldBorderRadius, other.dorTextFieldBorderRadius, t)!,
      dorTextFieldUnfocusedBorderWidth: lerpDouble(
        dorTextFieldUnfocusedBorderWidth,
        other.dorTextFieldUnfocusedBorderWidth,
        t,
      )!,
      dorTextFieldFocusedBorderWidth: lerpDouble(
        dorTextFieldFocusedBorderWidth,
        other.dorTextFieldFocusedBorderWidth,
        t,
      )!,
      dorSnackBarElevation: lerpDouble(dorSnackBarElevation, other.dorSnackBarElevation, t)!,
      dorSnackBarBorderRadius: lerpDouble(dorSnackBarBorderRadius, other.dorSnackBarBorderRadius, t)!,
      dorSwitchActiveTrackOutlineWidth: lerpDouble(
        dorSwitchActiveTrackOutlineWidth,
        other.dorSwitchActiveTrackOutlineWidth,
        t,
      )!,
      dorSwitchInactiveTrackOutlineWidth: lerpDouble(
        dorSwitchInactiveTrackOutlineWidth,
        other.dorSwitchInactiveTrackOutlineWidth,
        t,
      )!,
      dorLoaderSize: lerpDouble(dorLoaderSize, other.dorLoaderSize, t)!,
      dorLoaderStrokeWidth: lerpDouble(dorLoaderStrokeWidth, other.dorLoaderStrokeWidth, t)!,
      cupertinoDatePickerHeight: lerpDouble(cupertinoDatePickerHeight, other.cupertinoDatePickerHeight, t)!,
      pageImagePlaceholderSize: lerpDouble(pageImagePlaceholderSize, other.pageImagePlaceholderSize, t)!,
      dorDividerHeight: lerpDouble(dorDividerHeight, other.dorDividerHeight, t)!,
      dorDividerThickness: lerpDouble(dorDividerThickness, other.dorDividerThickness, t)!,
      dorErrorBoxVerticalPadding: lerpDouble(dorErrorBoxVerticalPadding, other.dorErrorBoxVerticalPadding, t)!,
      dorErrorBoxHorizontalPadding: lerpDouble(dorErrorBoxHorizontalPadding, other.dorErrorBoxHorizontalPadding, t)!,
      radiusNone: lerpDouble(radiusNone, other.radiusNone, t)!,
      radiusXXS: lerpDouble(radiusXXS, other.radiusXXS, t)!,
      radiusXS: lerpDouble(radiusXS, other.radiusXS, t)!,
      radiusS: lerpDouble(radiusS, other.radiusS, t)!,
      radiusSM: lerpDouble(radiusSM, other.radiusSM, t)!,
      radiusM: lerpDouble(radiusM, other.radiusM, t)!,
      radiusL: lerpDouble(radiusL, other.radiusL, t)!,
      radiusXL: lerpDouble(radiusXL, other.radiusXL, t)!,
      radiusXXL: lerpDouble(radiusXXL, other.radiusXXL, t)!,
      radiusFull: lerpDouble(radiusFull, other.radiusFull, t)!,
      dorButtonHeight: lerpDouble(dorButtonHeight, other.dorButtonHeight, t)!,
    );
  }
}

const DesignSystem designSystem = DesignSystem(
  dorButtonBorderRadius: 100,
  actionButtonStrokeWidth: 1.5,
  dorButtonElevation: 0,
  dorButtonLoaderSize: 16,
  dorButtonLoaderStrokeWidth: 4,
  dorButtonPaddingHorizontal: 48,
  dorButtonTextPaddingHorizontal: 16,
  dorButtonPaddingVertical: 12,
  dorButtonHeight: 48,
  dorCardBorderRadius: 8,
  dorNavigationBarBorderRadius: 16,
  dorCheckboxBorderRadius: 2,
  dorCheckboxSplashBorderRadius: 100,
  dorCheckboxBorderWidth: 2,
  dorCheckboxSize: 18,
  dorTextFieldBorderRadius: 12,
  dorTextFieldUnfocusedBorderWidth: 0.5,
  dorTextFieldFocusedBorderWidth: 3,
  dorSnackBarElevation: 0,
  dorSnackBarBorderRadius: 4,
  dorSwitchActiveTrackOutlineWidth: 0,
  dorSwitchInactiveTrackOutlineWidth: 2,
  dorLoaderSize: 24,
  dorLoaderStrokeWidth: 4,
  cupertinoDatePickerHeight: 216,
  pageImagePlaceholderSize: 45,
  dorDividerHeight: 1,
  dorDividerThickness: 1,
  dorErrorBoxVerticalPadding: 12,
  dorErrorBoxHorizontalPadding: 4,
  radiusNone: 0,
  radiusXXS: 2,
  radiusXS: 4,
  radiusS: 8,
  radiusSM: 12,
  radiusM: 16,
  radiusL: 24,
  radiusXL: 32,
  radiusXXL: 40,
  radiusFull: 1000,
);
