import 'package:flutter/material.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:core/domain/enums/time_to_read.dart';

extension TimeToReadExtension on TimeToRead {
  String toFormattedString(BuildContext context) {
    switch (this) {
      case TimeToRead.around5Min:
        return DesignSystemStrings.of(context).time_to_read_5_minutes;
      case TimeToRead.min10:
        return DesignSystemStrings.of(context).time_to_read_10_minutes;
      case TimeToRead.min20:
        return DesignSystemStrings.of(context).time_to_read_20_minutes;
      case TimeToRead.over20Min:
        return DesignSystemStrings.of(context).time_to_read_over_20_minutes;
    }
  }
}