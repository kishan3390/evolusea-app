import 'package:flutter/material.dart';
import 'package:intl/date_symbols.dart';
import 'package:intl/intl.dart';
import 'package:relative_time/relative_time.dart';

extension DateTimeExtension on DateTime {
  String toFormattedString(BuildContext context) => context.localDateFormat().format(this);

  String toFormattedStringWithTime(BuildContext context) => context.localDateTimeFormat.format(this);

  DateTime get startOfDay => DateUtils.dateOnly(this);

  DateTime get endOfDay => DateUtils.addDaysToDate(startOfDay, 1).subtract(const Duration(seconds: 1));

  bool isSameDate(DateTime other) => DateUtils.isSameDay(this, other);

  /// Returns the relative time label (e.g., "Today", "This Week", "This Month") for the given locale.
  String getRelativeTimeLabel(Locale locale) => relativeTimeLocale(
    locale,
    timeUnits: <TimeUnit>[TimeUnit.day, TimeUnit.week, TimeUnit.month, TimeUnit.year],
  );

  /// Determines if a date header should be shown by comparing this date's relative time label
  /// with another date's relative time label. Returns true if they differ or if [other] is null.
  bool shouldShowDateHeaderComparedTo(DateTime? other, Locale locale) {
    if (other == null) return true;
    return getRelativeTimeLabel(locale) != other.getRelativeTimeLabel(locale);
  }
}

extension DateFormatExtension on BuildContext {
  DateFormat get localDateTimeFormat {
    final String localeTag = Localizations.localeOf(this).toLanguageTag();
    final DateSymbols symbols = DateFormat.yMd(localeTag).dateSymbols;
    final String datePattern = symbols.DATEFORMATS[3];
    final String timePattern = symbols.TIMEFORMATS[3];
    final String template = symbols.DATETIMEFORMATS[3];
    final String combinedPattern = template.replaceFirst('{1}', datePattern).replaceFirst('{0}', timePattern);
    return DateFormat(combinedPattern, localeTag);
  }

  DateFormat localDateFormat() => DateFormat.yMd(Localizations.localeOf(this).toLanguageTag());
}
