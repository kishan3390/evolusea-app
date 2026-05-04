import 'package:equatable/equatable.dart';

sealed class NoteDetailsPresentationEvent extends Equatable {
  const NoteDetailsPresentationEvent();
  @override
  List<Object?> get props => <Object?>[];
}

class NoteDeleted extends NoteDetailsPresentationEvent {
  const NoteDeleted();
}

class NoteDeleteError extends NoteDetailsPresentationEvent {
  const NoteDeleteError();
}
