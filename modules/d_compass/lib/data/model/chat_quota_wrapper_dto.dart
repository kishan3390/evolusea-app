import 'package:d_compass/data/model/chat_quota_dto.dart';
import 'package:d_compass/domain/model/chat_quota_wrapper.dart';
import 'package:json_annotation/json_annotation.dart';

part 'chat_quota_wrapper_dto.g.dart';

@JsonSerializable()
class ChatQuotaWrapperDto {
  final ChatQuotaDto create;

  const ChatQuotaWrapperDto({required this.create});

  factory ChatQuotaWrapperDto.fromJson(Map<String, dynamic> json) => _$ChatQuotaWrapperDtoFromJson(json);
  Map<String, dynamic> toJson() => _$ChatQuotaWrapperDtoToJson(this);
}

extension ChatQuotaWrapperDtoMapper on ChatQuotaWrapperDto {
  ChatQuotaWrapper toDomain() => ChatQuotaWrapper(create: create.toDomain());
}
