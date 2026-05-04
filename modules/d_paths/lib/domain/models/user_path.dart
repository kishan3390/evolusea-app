import 'package:equatable/equatable.dart';
import 'package:core/domain/enums/path_status.dart';

class UserPath extends Equatable {
  final String id;
  final String title;
  final String? description;
  final DateTime date;
  final PathStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserPath({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => <Object?>[id, title, description, date, status, createdAt, updatedAt];
}

extension UserPathExtension on UserPath {
  UserPath copyWith({PathStatus? status, String? title, String? description, DateTime? date}) => UserPath(
    id: id,
    title: title ?? this.title,
    description: description ?? this.description,
    date: date ?? this.date,
    status: status ?? this.status,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}
