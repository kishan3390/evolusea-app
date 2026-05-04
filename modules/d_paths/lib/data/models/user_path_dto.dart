import 'package:core/domain/enums/path_status.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_path_dto.g.dart';

@JsonSerializable()
class UserPathDto {
  final String id;
  final String title;
  final String? description;
  final DateTime date;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserPathDto({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserPathDto.fromJson(Map<String, dynamic> json) => _$UserPathDtoFromJson(json);
  Map<String, dynamic> toJson() => _$UserPathDtoToJson(this);
}

extension UserPathDtoMapper on UserPathDto {
  UserPath toDomain() => UserPath(
    id: id,
    title: title,
    description: description,
    date: date.toLocal(),
    status: PathStatus.fromString(status),
    createdAt: createdAt.toLocal(),
    updatedAt: updatedAt.toLocal(),
  );
}
