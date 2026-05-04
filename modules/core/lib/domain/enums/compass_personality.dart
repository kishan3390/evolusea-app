import 'package:core/generated/l10n.dart';

enum CompassPersonality {
  support('support'),
  serenity('serenity'),
  clarity('clarity'),
  wisdom('wisdom'),
  care('care');

  final String value;

  const CompassPersonality(this.value);

  factory CompassPersonality.fromString(String value) => CompassPersonality.values.firstWhere((CompassPersonality personality) => personality.value == value);

  String get description => switch (this) {
    support => CoreStrings.current.compass_personality_support,
    serenity => CoreStrings.current.compass_personality_serenity,
    clarity => CoreStrings.current.compass_personality_clarity,
    wisdom => CoreStrings.current.compass_personality_wisdom,
    care => CoreStrings.current.compass_personality_care,
  };
}
