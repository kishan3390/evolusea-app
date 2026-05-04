import 'package:d_notes/domain/models/note.dart';
import 'package:equatable/equatable.dart';

sealed class SelectNotesState extends Equatable {
  const SelectNotesState();

  @override
  List<Object> get props => <Object>[];
}

class SelectNotesLoading extends SelectNotesState {
  const SelectNotesLoading();
}

class SelectNotesLoaded extends SelectNotesState {
  final List<Note> notes;

  const SelectNotesLoaded({required this.notes});

  @override
  List<Object> get props => <Object>[notes];
}