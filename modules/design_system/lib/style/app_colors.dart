import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  static AppColors of(BuildContext context) => Theme.of(context).extension<AppColors>()!;

  final DorColor primary;
  final DorColor secondary;
  final DorColor tertiary;
  final DorColor error;
  final DorColor success;
  final DorColor neutral;
  final Color transparent;

  const AppColors({
    required this.primary,
    required this.secondary,
    required this.tertiary,
    required this.error,
    required this.success,
    required this.neutral,
    this.transparent = Colors.transparent,
  });

  @override
  ThemeExtension<AppColors> lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) {
      return this;
    }

    return AppColors(
      primary: primary.lerp(other.primary, t),
      secondary: secondary.lerp(other.secondary, t),
      tertiary: tertiary.lerp(other.tertiary, t),
      error: error.lerp(other.error, t),
      success: success.lerp(other.success, t),
      neutral: neutral.lerp(other.neutral, t),
    );
  }

  @override
  ThemeExtension<AppColors> copyWith({
    DorColor? primary,
    DorColor? secondary,
    DorColor? tertiary,
    DorColor? error,
    DorColor? success,
    DorColor? neutral,
  }) => AppColors(
    primary: primary ?? this.primary,
    secondary: secondary ?? this.secondary,
    tertiary: tertiary ?? this.tertiary,
    error: error ?? this.error,
    success: success ?? this.success,
    neutral: neutral ?? this.neutral,
  );
}

class DorColor extends ColorSwatch<int> {
  /// Creates a color swatch with a variety of shades.
  ///
  /// You can add more shades by adding more values to the swatch.
  const DorColor(super.primary, super.swatch);

  /// The lightest shade.
  Color get shade0 => this[0]!;

  Color get shade10 => this[10]!;

  Color get shade20 => this[20]!;

  Color get shade30 => this[30]!;

  Color get shade40 => this[40]!;

  Color get shade50 => this[50]!;

  Color get shade60 => this[60]!;

  Color get shade70 => this[70]!;

  Color get shade80 => this[80]!;

  Color get shade90 => this[90]!;

  Color get shade95 => this[95]!;

  Color get shade99 => this[99]!;

  /// The darkest shade.
  Color get shade100 => this[100]!;

  /// The main color of the color swatch created by the constructor.
  Color get mainColor => this;

  DorColor lerp(DorColor other, double t) => DorColor(
    Color.lerp(this, other, t)!.toARGB32(),
    <int, Color>{
      0: Color.lerp(this[0], other[0], t)!,
      10: Color.lerp(this[10], other[10], t)!,
      20: Color.lerp(this[20], other[20], t)!,
      30: Color.lerp(this[30], other[30], t)!,
      40: Color.lerp(this[40], other[40], t)!,
      50: Color.lerp(this[50], other[50], t)!,
      60: Color.lerp(this[60], other[60], t)!,
      70: Color.lerp(this[70], other[70], t)!,
      80: Color.lerp(this[80], other[80], t)!,
      90: Color.lerp(this[90], other[90], t)!,
      95: Color.lerp(this[95], other[95], t)!,
      99: Color.lerp(this[99], other[99], t)!,
      100: Color.lerp(this[100], other[100], t)!,
    },
  );
}

const DorColor _mainPrimaryColor = DorColor(_primaryValue, <int, Color>{
  0: Color(0xFF001010),
  10: Color(0xFF001F1E),
  20: Color(0xFF002826),
  30: Color(0xFF003533),
  40: Color(0xFF004744),
  50: Color(_primaryValue),
  60: Color(0xFF307F7B),
  70: Color(0xFF61A9A5),
  80: Color(0xFF89C0BD),
  90: Color(0xFFA9D1D1),
  95: Color(0xFFD3E7E7),
  99: Color(0xFFEEF4F4),
  100: Color(0xFFFAFCFC),
});
const int _primaryValue = 0xFF005955;

const DorColor _mainSecondaryColor = DorColor(_secondaryValue, <int, Color>{
  0: Color(0xFF1E1B13),
  10: Color(0xFF312D25),
  20: Color(0xFF4C473B),
  30: Color(0xFF6D6759),
  40: Color(0xFF8C8471),
  50: Color(0xFFABA08A),
  60: Color(0xFFC7BB9E),
  70: Color(0xFFE2D5B9),
  80: Color(_secondaryValue),
  90: Color(0xFFF6EED9),
  95: Color(0xFFFBF7ED),
  99: Color(0xFFFDFBF5),
  100: Color(0xFFFEFDFB),
});
const int _secondaryValue = 0xFFF1E6CB;

const DorColor _mainTertiaryColor = DorColor(_tertiaryValue, <int, Color>{
  0: Color(0xFF0A1A1E),
  10: Color(0xFF122D33),
  20: Color(0xFF153E3E),
  30: Color(0xFF1B5050),
  40: Color(0xFF256A6A),
  50: Color(0xFF2E8585),
  60: Color(0xFF349C9C),
  70: Color(_tertiaryValue),
  80: Color(0xFF97DEDE),
  90: Color(0xFFC0E5E5),
  95: Color(0xFFDCF0F0),
  99: Color(0xFFEEF9F9),
  100: Color(0xFFFDFEFE),
});
const int _tertiaryValue = 0xFF4EBBBB;

const DorColor _mainSuccessColor = DorColor(_successValue, <int, Color>{
  0: Color(0xFF000B06),
  10: Color(0xFF001C0F),
  20: Color(0xFF002E18),
  30: Color(0xFF043F23),
  40: Color(0xFF09502F),
  50: Color(0xFF11623C),
  60: Color(0xFF147A4B),
  70: Color(0xFF1F945D),
  80: Color(_successValue),
  90: Color(0xFF6CC99E),
  95: Color(0xFFABE0C7),
  99: Color(0xFFE0F3EA),
  100: Color(0xFFF5FBF8),
});
const int _successValue = 0xFF2DB274;

const DorColor _mainErrorColor = DorColor(_errorValue, <int, Color>{
  0: Color(0xFF140000),
  10: Color(0xFF260101),
  20: Color(0xFF3D0606),
  30: Color(0xFF480B0B),
  40: Color(0xFF5D1313),
  50: Color(0xFF7C1515),
  60: Color(0xFF941B1B),
  70: Color(_errorValue),
  80: Color(0xFFCB6767),
  90: Color(0xFFDA9292),
  95: Color(0xFFE9BEBE),
  99: Color(0xFFF4DEDE),
  100: Color(0xFFFBF4F4),
});
const int _errorValue = 0xFFB52626;

const DorColor _mainNeutralColor = DorColor(_neutralValue, <int, Color>{
  0: Color(0xFF12120D),
  10: Color(0xFF2F2F2A),
  20: Color(0xFF4F4F4B),
  30: Color(0xFF6E6E69),
  40: Color(0xFF92918C),
  50: Color(0xFFB6B3AA),
  60: Color(0xFFD3D2C2),
  70: Color(0xFFEAE9D7),
  80: Color(0xFFF4F2E4),
  90: Color(_neutralValue),
  95: Color(0xFFFCFBF3),
  99: Color(0xFFFEFDF9),
  100: Color(0xFFFFFFFE),
});
const int _neutralValue = 0xFFF9F8EF;

const AppColors normalColors = AppColors(
  primary: _mainPrimaryColor,
  secondary: _mainSecondaryColor,
  tertiary: _mainTertiaryColor,
  error: _mainErrorColor,
  success: _mainSuccessColor,
  neutral: _mainNeutralColor,
);
