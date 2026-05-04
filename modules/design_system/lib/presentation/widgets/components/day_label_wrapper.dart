import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:relative_time/relative_time.dart';

class DayLabel extends StatelessWidget {
  const DayLabel({
    required this.shouldShowDateHeader,
    required this.currentNoteDate,
    required this.locale,
    required this.child,
  });

  final bool shouldShowDateHeader;
  final DateTime currentNoteDate;
  final Locale locale;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      if (shouldShowDateHeader)
        Padding(
          padding: EdgeInsetsDirectional.only(bottom: context.spacing.s, top: context.spacing.sm),
          child: Text(
            toBeginningOfSentenceCase(
              currentNoteDate.relativeTimeLocale(
                locale,
                timeUnits: <TimeUnit>[TimeUnit.day, TimeUnit.week, TimeUnit.month, TimeUnit.year],
              ),
            ),
            style: context.typography.labelSmall.colored(context.colors.neutral.shade20),
          ),
        ),
      child,
    ],
  );
}
