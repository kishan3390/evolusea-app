import 'package:equatable/equatable.dart';

class CreateVisionBoardRequest extends Equatable {
  final String title;
  final String? description;
  final List<String> pathsIds;
  final List<String> notesIds;
  final List<String> wisdomStoriesIds;

  const CreateVisionBoardRequest({
    required this.title,
    required this.description,
    required this.pathsIds,
    required this.notesIds,
    required this.wisdomStoriesIds,
  });

  @override
  List<Object?> get props => <Object?>[title, description, pathsIds, notesIds, wisdomStoriesIds];
}

