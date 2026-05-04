import 'package:json_annotation/json_annotation.dart';

part 'close_chat_request_dto.g.dart';

@JsonSerializable(createFactory: false)
class CloseChatRequestDto {
  final String compassChatId;

  const CloseChatRequestDto(this.compassChatId);

  Map<String, dynamic> toJson() => _$CloseChatRequestDtoToJson(this);
}