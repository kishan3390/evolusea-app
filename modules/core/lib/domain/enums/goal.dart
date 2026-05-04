//Hardcoded values for the goal
//DO NOT MODIFY UNLESS YOU CHECK IT WITH BACKEND TEAM

import 'package:core/generated/l10n.dart';

enum Goal {
  wellness('wellness'),
  growth('growth'),
  peace('peace'),
  kindness('kindness'),
  purpose('purpose');

  final String value;

  const Goal(this.value);

  factory Goal.fromString(String value) => Goal.values.firstWhere((Goal goal) => goal.value == value);


  @override
  String toString() => switch (this) {
    wellness => CoreStrings.current.generic_goal_wellness,
    growth => CoreStrings.current.generic_goal_growth,
    peace => CoreStrings.current.generic_goal_peace,
    kindness => CoreStrings.current.generic_goal_kindness,
    purpose => CoreStrings.current.generic_goal_purpose,
  };
}
