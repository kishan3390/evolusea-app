import 'package:core/domain/models/quota.dart';
import 'package:d_paths/domain/models/path_quota.dart';
import 'package:json_annotation/json_annotation.dart';

part 'path_quota_dto.g.dart';

@JsonSerializable()
class PathQuotaDto extends Quota {
  final int? limit;
  final int? remaining;

  const PathQuotaDto({required super.isAllowed, required this.limit, required this.remaining});

  factory PathQuotaDto.fromJson(Map<String, dynamic> json) => _$PathQuotaDtoFromJson(json);
  Map<String, dynamic> toJson() => _$PathQuotaDtoToJson(this);

  @override
  List<Object?> get props => <Object?>[isAllowed, limit, remaining];
}

extension PathQuotaDtoMapper on PathQuotaDto {
  PathQuota toDomain() => PathQuota(isAllowed: isAllowed, limit: limit, remaining: remaining);
}
