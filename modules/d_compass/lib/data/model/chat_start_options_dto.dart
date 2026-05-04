import 'package:d_compass/domain/model/chat_start_options.dart';
import 'package:json_annotation/json_annotation.dart';

part 'chat_start_options_dto.g.dart';

@JsonSerializable(createToJson: false)
class ChatStartOptionsDto {
  final bool isDailyQuoteAvailable;
  final bool isPersonalNoteAvailable;
  final bool isPathItemAvailable;
  final bool isCalendarEventAvailable;

  ChatStartOptionsDto(
    this.isDailyQuoteAvailable,
    this.isPersonalNoteAvailable,
    this.isPathItemAvailable,
    this.isCalendarEventAvailable,
  );

  factory ChatStartOptionsDto.fromJson(Map<String, dynamic> json) => _$ChatStartOptionsDtoFromJson(json);
}

extension ChatStartOptionsDtoMapper on ChatStartOptionsDto {
  ChatStartOptions toDomain() => ChatStartOptions(
    isDailyQuoteAvailable: isDailyQuoteAvailable,
    isPersonalNoteAvailable: isPersonalNoteAvailable,
    isPathItemAvailable: isPathItemAvailable,
    isCalendarEventAvailable: isCalendarEventAvailable,
  );
}
