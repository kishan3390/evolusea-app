import 'package:d_compass/domain/model/intention.dart';
import 'package:f_compass/generated/l10n.dart';
import 'package:f_compass/generated/assets.gen.dart';
import 'package:f_compass/presentation/model/intention_ui_model.dart';

extension IntentionExtensions on Intention {
  IntentionUiModel toUiModel() => switch (this) {
    Intention.balance => IntentionUiModel(
      intention: this,
      icon: Assets.images.svg.icons.balance,
      smallIcon: Assets.images.svg.icons.balance16,
      title: FCompassStrings.current.intention_balance_title,
      description: FCompassStrings.current.intention_balance_description,
    ),
    Intention.evolution => IntentionUiModel(
      intention: this,
      icon: Assets.images.svg.icons.evolution,
      smallIcon: Assets.images.svg.icons.evolution16,
      title: FCompassStrings.current.intention_evolution_title,
      description: FCompassStrings.current.intention_evolution_description,
    ),
    Intention.harmony => IntentionUiModel(
      intention: this,
      icon: Assets.images.svg.icons.harmony,
      smallIcon: Assets.images.svg.icons.harmony16,
      title: FCompassStrings.current.intention_harmony_title,
      description: FCompassStrings.current.intention_harmony_description,
    ),
    Intention.selfAwareness => IntentionUiModel(
      intention: this,
      icon: Assets.images.svg.icons.selfAwareness,
      smallIcon: Assets.images.svg.icons.selfAwareness16,
      title: FCompassStrings.current.intention_self_awareness_title,
      description: FCompassStrings.current.intention_self_awareness_description,
    ),
    Intention.wisdom => IntentionUiModel(
      intention: this,
      icon: Assets.images.svg.icons.wisdom,
      smallIcon: Assets.images.svg.icons.wisdom16,
      title: FCompassStrings.current.intention_wisdom_title,
      description: FCompassStrings.current.intention_wisdom_description,
    ),
    Intention.explore => IntentionUiModel(
      intention: this,
      icon: Assets.images.svg.icons.explore,
      smallIcon: Assets.images.svg.icons.explore16,
      title: FCompassStrings.current.intention_explore_title,
      description: FCompassStrings.current.intention_explore_description,
    ),
  };

  static Intention fromName(String name) => Intention.values.firstWhere(
    (Intention intention) => intention.name == name,
    orElse: () => throw ArgumentError('Unknown Intention name: $name'),
  );

  String toAnalyticsEventValue() =>
      name.replaceAllMapped(RegExp(r'[A-Z]'), (Match m) => '_${m.group(0)}').toLowerCase();
}
