import 'package:core/domain/enums/mood.dart';
import 'package:design_system/generated/assets.gen.dart';

extension MoodExtension on Mood {
  String get icon => switch (this) {
    Mood.overwhelmed => Assets.images.svg.icons.moodOverwhelmed,
    Mood.uncertain => Assets.images.svg.icons.moodUncertain,
    Mood.calm => Assets.images.svg.icons.moodCalm,
    Mood.motivated => Assets.images.svg.icons.moodMotivated,
  };
}
