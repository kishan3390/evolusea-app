import 'package:d_paths/domain/models/create_path_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_path_request_dto.g.dart';

@JsonSerializable(includeIfNull: false)
class CreatePathRequestDto {
  final String title;
  final String? description;
  final DateTime date;

  const CreatePathRequestDto({
    required this.title,
    required this.description,
    required this.date,
  });

  factory CreatePathRequestDto.fromJson(Map<String, dynamic> json) => _$CreatePathRequestDtoFromJson(json);
  Map<String, dynamic> toJson() => _$CreatePathRequestDtoToJson(this);
}

extension CreatePathRequestMapper on CreatePathRequest {
  CreatePathRequestDto toDto() => CreatePathRequestDto(
    title: title,
    description: description?.isEmpty ?? true ? null : description,
    date: date,
  );
}
