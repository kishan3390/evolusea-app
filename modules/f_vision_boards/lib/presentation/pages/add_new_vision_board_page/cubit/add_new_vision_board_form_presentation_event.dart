import 'package:equatable/equatable.dart';

sealed class AddNewVisionBoardFormPresentationEvent extends Equatable {
  const AddNewVisionBoardFormPresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

final class PathsModifiedPresentationEvent extends AddNewVisionBoardFormPresentationEvent {
  const PathsModifiedPresentationEvent();
}

final class NotesModifiedPresentationEvent extends AddNewVisionBoardFormPresentationEvent {
  const NotesModifiedPresentationEvent();
}

final class WisdomStoriesModifiedPresentationEvent extends AddNewVisionBoardFormPresentationEvent {
  const WisdomStoriesModifiedPresentationEvent();
}
