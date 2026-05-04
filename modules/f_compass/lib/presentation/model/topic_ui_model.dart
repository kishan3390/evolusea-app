import 'package:d_compass/domain/model/topic.dart';

class TopicUiModel {
  final Topic topic;
  final String icon;
  final String smallIcon;
  final String title;
  final String? disabledDescription;
  final String? disabledActionTitle;

  bool get hasDisabledInfo =>
      disabledDescription != null && disabledActionTitle != null;

  const TopicUiModel({
    required this.topic,
    required this.icon,
    required this.smallIcon,
    required this.title,
    this.disabledDescription,
    this.disabledActionTitle,
  });
}
