import 'package:d_notes/domain/models/note.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_vision_boards/domain/models/item_with_status.dart';
import 'package:d_vision_boards/domain/models/vision_board_item_status.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:equatable/equatable.dart';

class VisionBoardDetails extends Equatable {
  final String id;
  final String title;
  final String? description;
  final List<String> pathsIds;
  final List<String> notesIds;
  final List<String> wisdomStoriesIds;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<ItemWithStatus<WisdomStory>> wisdomStories;
  final List<ItemWithStatus<Note>> notes;
  final List<ItemWithStatus<UserPath>> paths;

  const VisionBoardDetails({
    required this.id,
    required this.title,
    required this.description,
    required this.pathsIds,
    required this.notesIds,
    required this.wisdomStoriesIds,
    required this.createdAt,
    required this.updatedAt,
    required this.wisdomStories,
    required this.notes,
    required this.paths,
  });

  List<WisdomStory> get validWisdomStories =>
      wisdomStories
          .where((ItemWithStatus<WisdomStory> item) => item.status == VisionBoardItemStatus.ok && item.data != null)
          .map((ItemWithStatus<WisdomStory> item) => item.data!)
          .toList();

  List<Note> get validNotes =>
      notes
          .where((ItemWithStatus<Note> item) => item.status == VisionBoardItemStatus.ok && item.data != null)
          .map((ItemWithStatus<Note> item) => item.data!)
          .toList();

  List<UserPath> get validPaths =>
      paths
          .where((ItemWithStatus<UserPath> item) => item.status == VisionBoardItemStatus.ok && item.data != null)
          .map((ItemWithStatus<UserPath> item) => item.data!)
          .toList();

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
        wisdomStories,
        notes,
        paths,
      ];
}
