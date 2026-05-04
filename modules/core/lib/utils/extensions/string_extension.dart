import 'package:core/generated/l10n.dart';

extension StringExtension on String {

  /// Maps ISO8601 duration string to human-readable string
  String get fromIso8601Duration {
    switch (this) {
      case 'P10Y':
        return CoreStrings.current.duration_decennial;
      case 'P4Y':
        return CoreStrings.current.duration_quadrennial;
      case 'P1Y':
        return CoreStrings.current.duration_annual;
      case 'P2M':
        return CoreStrings.current.duration_bimonthly;
      case 'P0.5M':
        return CoreStrings.current.duration_semimonthly;
      case 'P3.5D':
        return CoreStrings.current.duration_semiweekly;
      case 'P1D':
        return CoreStrings.current.duration_daily;
      case 'P0.5W':
        return CoreStrings.current.duration_half_weekly;
      case 'P2W':
        return CoreStrings.current.duration_biweekly;
      case 'P6M':
        return CoreStrings.current.duration_semiannual;
      case 'P2Y':
        return CoreStrings.current.duration_biennial;
      case 'P3Y':
        return CoreStrings.current.duration_triennial;
      case 'P0.33W':
        return CoreStrings.current.duration_three_times_a_week;
      case 'P0.33M':
        return CoreStrings.current.duration_three_times_a_month;
      case 'PT1S':
        return CoreStrings.current.duration_continuously_updated;
      case 'P1M':
        return CoreStrings.current.duration_monthly;
      case 'P3M':
        return CoreStrings.current.duration_quarterly;
      case 'P4M':
        return CoreStrings.current.duration_three_times_a_year;
      case 'P1W':
        return CoreStrings.current.duration_weekly;
      case 'PT1H':
        return CoreStrings.current.duration_hourly;
      default:
        return this;
    }
  }

  /// Maps ISO8601 duration string to short form with numeric value using localized plurals
  /// Returns "month" for 1 month, "2months" for 2 months, etc.
  String get toShortFormattedDuration {
    // Remove 'P' prefix and handle time component 'T'
    String duration = replaceFirst('P', '');
    final bool hasTimeComponent = duration.startsWith('T');
    if (hasTimeComponent) {
      duration = duration.replaceFirst('T', '');
    }

    // Extract number and unit from the duration string
    final RegExp pattern = RegExp(r'([\d.]+)([YMWDHMS])');
    final Match? match = pattern.firstMatch(duration);

    if (match != null) {
      final String numberStr = match.group(1) ?? '1';
      final String unit = match.group(2) ?? '';

      // Parse the number (handles both integers and decimals)
      final num count = num.tryParse(numberStr) ?? 1;

      // Map unit to the appropriate plural method
      return switch (unit) {
        'Y' => CoreStrings.current.duration_short_year(count),
        'M' =>
          hasTimeComponent
              ? CoreStrings.current.duration_short_minute(count)
              : CoreStrings.current.duration_short_month(count),
        'W' => CoreStrings.current.duration_short_week(count),
        'D' => CoreStrings.current.duration_short_day(count),
        'H' => CoreStrings.current.duration_short_hour(count),
        'S' => CoreStrings.current.duration_short_second(count),
        _ => this,
      };
    }

    // Fallback: try to extract unit without number (default to 1)
    if (contains('Y')) return CoreStrings.current.duration_short_year(1);
    if (contains('M') && !contains('T')) return CoreStrings.current.duration_short_month(1);
    if (contains('W')) return CoreStrings.current.duration_short_week(1);
    if (contains('D')) return CoreStrings.current.duration_short_day(1);
    if (contains('H')) return CoreStrings.current.duration_short_hour(1);
    if (contains('S')) return CoreStrings.current.duration_short_second(1);
    return this;
  }
}
