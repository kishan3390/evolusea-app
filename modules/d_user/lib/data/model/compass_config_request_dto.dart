import 'package:json_annotation/json_annotation.dart';

part 'compass_config_request_dto.g.dart';

@JsonSerializable()
class CompassConfigRequestDto {
  final String goal;
  final String personality;

  const CompassConfigRequestDto({
    required this.goal,
    required this.personality,
  });

  factory CompassConfigRequestDto.fromJson(Map<String, dynamic> json) => _$CompassConfigRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CompassConfigRequestDtoToJson(this);
}
