import 'package:core/generated/l10n.dart';

enum Mood {
  calm('calm'),
  motivated('motivated'),

  uncertain('uncertain'),
  overwhelmed('overwhelmed');

  final String value;

  const Mood(this.value);

  factory Mood.fromString(String value) => Mood.values.firstWhere((Mood mood) => mood.value == value);

  @override
  String toString() => switch (this) {
    overwhelmed => CoreStrings.current.mood_overwhelmed,
    uncertain => CoreStrings.current.mood_uncertain,
    calm => CoreStrings.current.mood_calm,
    motivated => CoreStrings.current.mood_motivated,
  };
}
