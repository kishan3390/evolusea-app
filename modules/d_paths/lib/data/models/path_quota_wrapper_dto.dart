import 'package:d_paths/data/models/path_quota_dto.dart';
import 'package:d_paths/domain/models/path_quota_wrapper.dart';
import 'package:json_annotation/json_annotation.dart';

part 'path_quota_wrapper_dto.g.dart';

@JsonSerializable()
class PathQuotaWrapperDto {
  final PathQuotaDto create;

  const PathQuotaWrapperDto({required this.create});

  factory PathQuotaWrapperDto.fromJson(Map<String, dynamic> json) => _$PathQuotaWrapperDtoFromJson(json);
  Map<String, dynamic> toJson() => _$PathQuotaWrapperDtoToJson(this);
}

extension PathQuotaWrapperDtoMapper on PathQuotaWrapperDto {
  PathQuotaWrapper toDomain() => PathQuotaWrapper(create: create.toDomain());
}
