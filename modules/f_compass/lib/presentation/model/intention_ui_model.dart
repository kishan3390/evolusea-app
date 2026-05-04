import 'package:d_compass/domain/model/intention.dart';

class IntentionUiModel {
  final Intention intention;
  final String icon;
  final String smallIcon;
  final String title;
  final String description;

  const IntentionUiModel({
    required this.intention,
    required this.icon,
    required this.smallIcon,
    required this.title,
    required this.description,
  });
}
