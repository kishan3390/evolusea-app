import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

extension TextColors on TextStyle {
  TextStyle colored(Color color) => copyWith(color: color);

  TextStyle primary(BuildContext context) => colored(context.colors.primary);

  TextStyle error(BuildContext context) => colored(context.colors.error);
}

@immutable
class AppTypography extends ThemeExtension<AppTypography> {
  final TextStyle displayLarge;
  final TextStyle displayMedium;
  final TextStyle displaySmall;
  final TextStyle headlineLarge;
  final TextStyle headlineMedium;
  final TextStyle headlineSmall;
  final TextStyle titleExtraLarge;
  final TextStyle titleLarge;
  final TextStyle titleMedium;
  final TextStyle titleSmall;
  final TextStyle bodyMedium;
  final TextStyle labelLarge;
  final TextStyle bodyLarge;
  final TextStyle bodySmall;
  final TextStyle labelMedium;
  final TextStyle labelSmall;

  const AppTypography({
    required this.displayLarge,
    required this.displayMedium,
    required this.displaySmall,
    required this.headlineLarge,
    required this.headlineMedium,
    required this.headlineSmall,
    required this.titleExtraLarge,
    required this.titleLarge,
    required this.titleMedium,
    required this.titleSmall,
    required this.bodyMedium,
    required this.labelLarge,
    required this.labelMedium,
    required this.labelSmall,
    required this.bodyLarge,
    required this.bodySmall,
  });

  @override
  ThemeExtension<AppTypography> copyWith({
    TextStyle? displayLarge,
    TextStyle? displayMedium,
    TextStyle? displaySmall,
    TextStyle? headlineLarge,
    TextStyle? headlineMedium,
    TextStyle? headlineSmall,
    TextStyle? titleExtraLarge,
    TextStyle? titleLarge,
    TextStyle? titleMedium,
    TextStyle? titleSmall,
    TextStyle? bodyMedium,
    TextStyle? header4,
    TextStyle? labelLarge,
    TextStyle? bodyLarge,
    TextStyle? bodySmall,
    TextStyle? labelMedium,
    TextStyle? labelSmall,
  }) => AppTypography(
    displayLarge: displayLarge ?? this.displayLarge,
    displayMedium: displayMedium ?? this.displayMedium,
    displaySmall: displaySmall ?? this.displaySmall,
    headlineLarge: headlineLarge ?? this.headlineLarge,
    headlineMedium: headlineMedium ?? this.headlineMedium,
    headlineSmall: headlineSmall ?? this.headlineSmall,
    titleExtraLarge: titleExtraLarge ?? this.titleExtraLarge,
    titleLarge: titleLarge ?? this.titleLarge,
    titleMedium: titleMedium ?? this.titleMedium,
    titleSmall: titleSmall ?? this.titleSmall,
    bodyMedium: bodyMedium ?? this.bodyMedium,
    labelLarge: labelLarge ?? this.labelLarge,
    bodyLarge: bodyLarge ?? this.bodyLarge,
    bodySmall: bodySmall ?? this.bodySmall,
    labelMedium: labelMedium ?? this.labelMedium,
    labelSmall: labelSmall ?? this.labelSmall,
  );

  @override
  ThemeExtension<AppTypography> lerp(ThemeExtension<AppTypography>? other, double t) => this;
}

const String baseFontFamily = 'HostGrotesk';
const String secondaryFontFamily = 'InstrumentSans';

const AppTypography baseAppTypography = AppTypography(
  displayLarge: TextStyle(
    fontSize: 64,
    fontWeight: FontWeight.w700,
    height: 72.0 / 64.0,
    letterSpacing: -0.1,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: baseFontFamily,
  ),
  displayMedium: TextStyle(
    fontSize: 56,
    fontWeight: FontWeight.w600,
    height: 65.0 / 56.0,
    letterSpacing: -0.1,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: baseFontFamily,
  ),
  displaySmall: TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.w600,
    height: 56.0 / 48.0,
    letterSpacing: -0.1,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: baseFontFamily,
  ),
  headlineLarge: TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w600,
    height: 48.0 / 40.0,
    letterSpacing: -0.15,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: baseFontFamily,
  ),
  headlineMedium: TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.w600,
    height: 44.0 / 36.0,
    letterSpacing: -0.15,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: baseFontFamily,
  ),
  headlineSmall: TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w600,
    height: 40.0 / 32.0,
    letterSpacing: -0.15,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: baseFontFamily,
  ),
  titleExtraLarge: TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w500,
    height: 36.0 / 28.0,
    letterSpacing: -0.2,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: baseFontFamily,
  ),
  titleLarge: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 32.0 / 24.0,
    letterSpacing: -0.2,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: baseFontFamily,
  ),
  titleMedium: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 28.0 / 20.0,
    letterSpacing: -0.2,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: baseFontFamily,
  ),
  titleSmall: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 24.0 / 16.0,
    letterSpacing: -0.25,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: baseFontFamily,
  ),
  labelLarge: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 24.0 / 16.0,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: baseFontFamily,
  ),
  labelMedium: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 20.0 / 14.0,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: baseFontFamily,
  ),
  labelSmall: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 16.0 / 12.0,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: baseFontFamily,
  ),
  bodyLarge: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24.0 / 16.0,
    leadingDistribution: TextLeadingDistribution.even,
    letterSpacing: 0,
    fontFamily: secondaryFontFamily,
  ),
  bodyMedium: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20.0 / 14.0,
    leadingDistribution: TextLeadingDistribution.even,
    letterSpacing: 0,
    fontFamily: secondaryFontFamily,
  ),
  bodySmall: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16.0 / 12.0,
    letterSpacing: 0,
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: secondaryFontFamily,
  ),
);
