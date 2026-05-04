import 'package:core/domain/models/quota.dart';
import 'package:d_compass/domain/model/chat_quota.dart';
import 'package:json_annotation/json_annotation.dart';

part 'chat_quota_dto.g.dart';

@JsonSerializable()
class ChatQuotaDto extends Quota {
  final int? limit;
  final int? remaining;

  const ChatQuotaDto({required super.isAllowed, required this.limit, required this.remaining});

  factory ChatQuotaDto.fromJson(Map<String, dynamic> json) => _$ChatQuotaDtoFromJson(json);
  Map<String, dynamic> toJson() => _$ChatQuotaDtoToJson(this);

  @override
  List<Object?> get props => <Object?>[isAllowed, limit, remaining];
}

extension ChatQuotaDtoMapper on ChatQuotaDto {
  ChatQuota toDomain() => ChatQuota(isAllowed: isAllowed, limit: limit, remaining: remaining);
}
