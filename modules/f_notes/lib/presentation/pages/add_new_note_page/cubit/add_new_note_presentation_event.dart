import 'package:equatable/equatable.dart';

sealed class AddNewNotePresentationEvent extends Equatable {
  const AddNewNotePresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

final class AddNewNoteSuccess extends AddNewNotePresentationEvent {
  const AddNewNoteSuccess();
}

final class AddNewNoteFailure extends AddNewNotePresentationEvent {
  const AddNewNoteFailure();
}

final class NoteUpdated extends AddNewNotePresentationEvent {
  const NoteUpdated();
}
