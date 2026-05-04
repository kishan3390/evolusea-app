import 'package:d_compass/domain/model/topic.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:f_compass/generated/l10n.dart';
import 'package:design_system/generated/assets.gen.dart' as design_system_assets;
import 'package:f_compass/generated/assets.gen.dart' as f_compass_assets;
import 'package:f_compass/presentation/model/topic_ui_model.dart';

extension TopicExtensions on Topic {
  TopicUiModel toUiModel() => switch (this) {
    Topic.quote => TopicUiModel(
      topic: this,
      icon: design_system_assets.Assets.images.svg.icons.formatQuote,
      smallIcon: f_compass_assets.Assets.images.svg.icons.formatQuote,
      title: FCompassStrings.current.topic_daily_quote_title,
    ),
    Topic.openQuestion => TopicUiModel(
      topic: this,
      icon: f_compass_assets.Assets.images.svg.icons.moreHoriz,
      smallIcon: f_compass_assets.Assets.images.svg.icons.moreHoriz16,
      title: FCompassStrings.current.topic_open_question_title,
    ),
    Topic.note => TopicUiModel(
      topic: this,
      icon: f_compass_assets.Assets.images.svg.icons.note,
      smallIcon: f_compass_assets.Assets.images.svg.icons.note16,
      title: FCompassStrings.current.topic_note_title,
      disabledDescription: FCompassStrings.current.topic_note_disabled_description,
      disabledActionTitle: FCompassStrings.current.topic_note_disabled_action_title,
    ),
    Topic.calendarEvent => TopicUiModel(
      topic: this,
      icon: f_compass_assets.Assets.images.svg.icons.calendar,
      smallIcon: f_compass_assets.Assets.images.svg.icons.calendar16,
      title: FCompassStrings.current.topic_calendar_event_title,
      disabledDescription: FCompassStrings.current.topic_calendar_event_disabled_description,
    ),
    Topic.path => TopicUiModel(
      topic: this,
      icon: Assets.images.svg.icons.path,
      smallIcon: Assets.images.svg.icons.path,
      title: FCompassStrings.current.topic_path_title,
      disabledDescription: FCompassStrings.current.topic_path_disabled_description,
      disabledActionTitle: FCompassStrings.current.topic_path_disabled_action_title,
    ),
  };

  static Topic fromName(String name) => Topic.values.firstWhere(
    (Topic topic) => topic.name == name,
    orElse: () => throw ArgumentError('Unknown Topic name: $name'),
  );

  String toAnalyticsEventValue() =>
      name.replaceAllMapped(RegExp(r'[A-Z]'), (Match m) => '_${m.group(0)}').toLowerCase();
}
