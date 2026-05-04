import 'package:core/domain/models/quota.dart';
import 'package:d_notes/domain/models/note_quota.dart';
import 'package:json_annotation/json_annotation.dart';

part 'note_quota_dto.g.dart';

@JsonSerializable()
class NoteQuotaDto extends Quota {
  final int? limit;
  final int? remaining;

  const NoteQuotaDto({required super.isAllowed, required this.limit, required this.remaining});

  factory NoteQuotaDto.fromJson(Map<String, dynamic> json) => _$NoteQuotaDtoFromJson(json);
  Map<String, dynamic> toJson() => _$NoteQuotaDtoToJson(this);

  @override
  List<Object?> get props => <Object?>[isAllowed, limit, remaining];
}

extension NoteQuotaDtoMapper on NoteQuotaDto {
  NoteQuota toDomain() => NoteQuota(isAllowed: isAllowed, limit: limit, remaining: remaining);
}
