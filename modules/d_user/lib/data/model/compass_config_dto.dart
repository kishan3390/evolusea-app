import 'package:core/domain/enums/compass_personality.dart';
import 'package:core/domain/enums/goal.dart';
import 'package:d_user/domain/model/compass_config.dart';
import 'package:json_annotation/json_annotation.dart';

part 'compass_config_dto.g.dart';

@JsonSerializable()
class CompassConfigDto {
  final String goal;
  final String personality;

  const CompassConfigDto({
    required this.goal,
    required this.personality,
  });

  factory CompassConfigDto.fromJson(Map<String, dynamic> json) => _$CompassConfigDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CompassConfigDtoToJson(this);
}

extension CompassConfigDtoMapper on CompassConfigDto {
  CompassConfig toDomain() => CompassConfig(
    goal: Goal.fromString(goal),
    compassPersonality: CompassPersonality.fromString(personality),
  );
}
