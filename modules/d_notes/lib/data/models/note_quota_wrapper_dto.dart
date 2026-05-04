import 'package:d_notes/data/models/note_quota_dto.dart';
import 'package:d_notes/domain/models/note_quota_wrapper.dart';
import 'package:json_annotation/json_annotation.dart';

part 'note_quota_wrapper_dto.g.dart';

@JsonSerializable()
class NoteQuotaWrapperDto {
  final NoteQuotaDto create;

  const NoteQuotaWrapperDto({required this.create});

  factory NoteQuotaWrapperDto.fromJson(Map<String, dynamic> json) => _$NoteQuotaWrapperDtoFromJson(json);
  Map<String, dynamic> toJson() => _$NoteQuotaWrapperDtoToJson(this);
}

extension NoteQuotaWrapperDtoMapper on NoteQuotaWrapperDto {
  NoteQuotaWrapper toDomain() => NoteQuotaWrapper(create: create.toDomain());
}
