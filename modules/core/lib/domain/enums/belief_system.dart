import 'package:core/generated/l10n.dart';

//Hardcoded values for the belief system
//DO NOT MODIFY UNLESS YOU CHECK IT WITH BACKEND TEAM
const String _chineseBuddhism = 'chinese-buddhism';
const String _thaiBuddhism = 'thai-buddhism';
const String _hinduism = 'hinduism';
const String _islam = 'islam';
const String _christianity = 'christianity';
const String _other = 'other';

enum BeliefSystem {
  chineseBuddhism(_chineseBuddhism),
  thaiBuddhism(_thaiBuddhism),
  hinduism(_hinduism),
  islam(_islam),
  christianity(_christianity),
  other(_other);

  final String value;

  const BeliefSystem(this.value);

  factory BeliefSystem.fromString(String value) => BeliefSystem.values.firstWhere((BeliefSystem beliefSystem) => beliefSystem.value == value);

  @override
  String toString() => switch (this) {
    chineseBuddhism => CoreStrings.current.belief_system_chinese_buddhism,
    thaiBuddhism => CoreStrings.current.belief_system_thai_buddhism,
    hinduism => CoreStrings.current.belief_system_hinduism,
    islam => CoreStrings.current.belief_system_islam,
    christianity => CoreStrings.current.belief_system_christianity,
    other => CoreStrings.current.belief_system_other,
  };
}
