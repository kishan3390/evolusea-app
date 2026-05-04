import 'package:equatable/equatable.dart';
import 'package:core/domain/enums/mood.dart';


class Note extends Equatable {
  final String id;
  final String title;
  final String? description;
  final Mood mood;
  final bool anonymousSharingEnabled;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Note({required this.id, required this.title, required this.description, required this.mood, required this.anonymousSharingEnabled, required this.createdAt, required this.updatedAt});

  @override
  List<Object?> get props => <Object?>[id, title, description, mood, anonymousSharingEnabled, createdAt, updatedAt];
}