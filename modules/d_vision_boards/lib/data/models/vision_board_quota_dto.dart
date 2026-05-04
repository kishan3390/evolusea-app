import 'package:core/domain/models/quota.dart';
import 'package:d_vision_boards/domain/models/vision_board_quota.dart';
import 'package:json_annotation/json_annotation.dart';

part 'vision_board_quota_dto.g.dart';

@JsonSerializable()
class VisionBoardQuotaDto extends Quota {
  final int? limit;
  final int? remaining;

  const VisionBoardQuotaDto({required super.isAllowed, required this.limit, required this.remaining});

  factory VisionBoardQuotaDto.fromJson(Map<String, dynamic> json) => _$VisionBoardQuotaDtoFromJson(json);
  Map<String, dynamic> toJson() => _$VisionBoardQuotaDtoToJson(this);

  @override
  List<Object?> get props => <Object?>[isAllowed, limit, remaining];
}

extension VisionBoardQuotaDtoMapper on VisionBoardQuotaDto {
  VisionBoardQuota toDomain() => VisionBoardQuota(isAllowed: isAllowed, limit: limit, remaining: remaining);
}

