import 'package:design_system/generated/assets.gen.dart';
import 'package:core/domain/enums/compass_personality.dart';

extension CompassPersonalityExtension on CompassPersonality {
  String get icon => switch (this) {
    CompassPersonality.support => Assets.images.svg.icons.friend,
    CompassPersonality.serenity => Assets.images.svg.icons.monk,
    CompassPersonality.clarity => Assets.images.svg.icons.schoolOutline,
    CompassPersonality.wisdom => Assets.images.svg.icons.medalOutline,
    CompassPersonality.care => Assets.images.svg.icons.handHeartOutline,
  };
}
