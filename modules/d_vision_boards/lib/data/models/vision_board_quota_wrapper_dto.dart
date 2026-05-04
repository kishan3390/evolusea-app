import 'package:d_vision_boards/data/models/vision_board_quota_dto.dart';
import 'package:d_vision_boards/domain/models/vision_board_quota_wrapper.dart';
import 'package:json_annotation/json_annotation.dart';

part 'vision_board_quota_wrapper_dto.g.dart';

@JsonSerializable()
class VisionBoardQuotaWrapperDto {
  final VisionBoardQuotaDto create;

  const VisionBoardQuotaWrapperDto({required this.create});

  factory VisionBoardQuotaWrapperDto.fromJson(Map<String, dynamic> json) => _$VisionBoardQuotaWrapperDtoFromJson(json);
  Map<String, dynamic> toJson() => _$VisionBoardQuotaWrapperDtoToJson(this);
}

extension VisionBoardQuotaWrapperDtoMapper on VisionBoardQuotaWrapperDto {
  VisionBoardQuotaWrapper toDomain() => VisionBoardQuotaWrapper(create: create.toDomain());
}

