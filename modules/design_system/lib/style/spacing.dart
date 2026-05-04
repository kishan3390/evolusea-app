import 'dart:ui';

import 'package:flutter/material.dart';

/// Fields of this [Spacing] class are taken from the Figma table of sizes.
/// You DO NOT add new generic size fields to this class without approval from the designer.
///
/// If there is a need for the size that is not in the [Spacing] class, you can add new field following the naming convention:
/// 1. where the size is used (page name)
/// 2. in which component it is used (eg. SubmitButton)
/// 3. what property of the component it is used for (eg. Padding)
/// Full example of the field name: checkoutPageSubmitButtonPadding
///
/// Use this class by calling eg. context.spacing.l or Spacing.of(context).l
@immutable
class Spacing extends ThemeExtension<Spacing> {
  static Spacing of(BuildContext context) => Theme.of(context).extension<Spacing>()!;

  /// 0.0
  final double zero;

  /// 4.0
  final double xxs;

  /// 8.0
  final double xs;

  /// 12.0
  final double s;

  /// 16.0
  final double sm;

  /// 24.0
  final double m;

  /// 32.0
  final double ml;

  /// 40.0
  final double l;

  /// 48.0
  final double xl;

  /// 64.0
  final double xxl;

  const Spacing({
    required this.zero,
    required this.xxs,
    required this.xs,
    required this.s,
    required this.sm,
    required this.m,
    required this.ml,
    required this.l,
    required this.xl,
    required this.xxl,
  });

  @override
  ThemeExtension<Spacing> copyWith({
    double? xxs,
    double? xs,
    double? s,
    double? sm,
    double? m,
    double? ml,
    double? l,
    double? xl,
    double? xxl,
    double? appBarHeight,
    double? dorLoaderSize,
  }) => Spacing(
    zero: zero,
    xxs: xxs ?? this.xxs,
    xs: xs ?? this.xs,
    s: s ?? this.s,
    sm: sm ?? this.sm,
    m: m ?? this.m,
    ml: ml ?? this.ml,
    l: l ?? this.l,
    xl: xl ?? this.xl,
    xxl: xxl ?? this.xxl,
  );

  @override
  ThemeExtension<Spacing> lerp(covariant ThemeExtension<Spacing>? other, double t) {
    if (other is! Spacing) {
      return this;
    }

    return Spacing(
      zero: zero,
      xxs: lerpDouble(xxs, other.xxs, t)!,
      xs: lerpDouble(xs, other.xs, t)!,
      s: lerpDouble(s, other.s, t)!,
      sm: lerpDouble(sm, other.sm, t)!,
      m: lerpDouble(m, other.m, t)!,
      ml: lerpDouble(ml, other.ml, t)!,
      l: lerpDouble(l, other.l, t)!,
      xl: lerpDouble(xl, other.xl, t)!,
      xxl: lerpDouble(xxl, other.xxl, t)!,
    );
  }
}

const Spacing spacing = Spacing(
  zero: 0,
  xxs: 4,
  xs: 8,
  s: 12,
  sm: 16,
  m: 24,
  ml: 32,
  l: 40,
  xl: 48,
  xxl: 64,
);
