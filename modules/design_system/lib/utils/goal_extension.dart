import "package:core/domain/enums/goal.dart";
import "package:design_system/generated/assets.gen.dart";

extension GoalExtension on Goal {
  String get icon => switch (this) {
    Goal.wellness => Assets.images.svg.icons.favorite,
    Goal.growth => Assets.images.svg.icons.growth,
    Goal.peace => Assets.images.svg.icons.balance1,
    Goal.kindness => Assets.images.svg.icons.kindness,
    Goal.purpose => Assets.images.svg.icons.lightbulbOutline,
  };
}
