import 'package:equatable/equatable.dart';

class VisionBoardSimple extends Equatable {
  final String id;
  final String title;
  final String? description;
  final List<String> pathsIds;
  final List<String> notesIds;
  final List<String> wisdomStoriesIds;
  final DateTime createdAt;
  final DateTime updatedAt;

  const VisionBoardSimple({
    required this.id,
    required this.title,
    required this.description,
    required this.pathsIds,
    required this.notesIds,
    required this.wisdomStoriesIds,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => <Object?>[
    id,
    title,
    description,
    pathsIds,
    notesIds,
    wisdomStoriesIds,
    createdAt,
    updatedAt,
  ];
}
