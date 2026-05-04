import 'package:d_compass/domain/model/intention.dart' as domain;
import 'package:d_compass/domain/model/topic.dart' as domain;
import 'package:json_annotation/json_annotation.dart';

enum IntentionDto {
  balance,
  evolution,
  harmony,
  @JsonValue('awareness')
  selfAwareness,
  wisdom,
  explore,
}

enum TopicDto {
  @JsonValue('quote')
  quote,
  @JsonValue('open-question')
  openQuestion,
  @JsonValue('personal-note')
  note,
  @JsonValue('calendar-event')
  calendarEvent,
  @JsonValue('path-item')
  path,
}

extension IntentionDomainToDto on domain.Intention {
  IntentionDto toDto() => switch (this) {
    domain.Intention.balance => IntentionDto.balance,
    domain.Intention.evolution => IntentionDto.evolution,
    domain.Intention.harmony => IntentionDto.harmony,
    domain.Intention.selfAwareness => IntentionDto.selfAwareness,
    domain.Intention.wisdom => IntentionDto.wisdom,
    domain.Intention.explore => IntentionDto.explore,
  };
}

extension TopicDomainToDto on domain.Topic {
  TopicDto toDto() => switch (this) {
    domain.Topic.quote => TopicDto.quote,
    domain.Topic.openQuestion => TopicDto.openQuestion,
    domain.Topic.note => TopicDto.note,
    domain.Topic.calendarEvent => TopicDto.calendarEvent,
    domain.Topic.path => TopicDto.path,
  };
}
