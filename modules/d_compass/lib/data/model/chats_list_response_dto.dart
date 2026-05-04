import 'package:d_compass/data/model/chat_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'chats_list_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class ChatsListResponseDto {
  final List<ChatResponseDto> items;
  final int totalPages;
  final int totalItems;
  final bool hasMore;

  ChatsListResponseDto(
    this.items,
    this.totalPages,
    this.totalItems,
    this.hasMore,
  );

  factory ChatsListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ChatsListResponseDtoFromJson(json);
}