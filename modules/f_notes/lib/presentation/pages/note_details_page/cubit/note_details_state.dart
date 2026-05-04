import 'package:d_notes/domain/models/note.dart';
import 'package:equatable/equatable.dart';

sealed class NoteDetailsState extends Equatable {
  const NoteDetailsState();

  @override
  List<Object?> get props => <Object?>[];
}

class NoteDetailsStateLoading extends NoteDetailsState {
  const NoteDetailsStateLoading();
}

class NoteDetailsStateError extends NoteDetailsState {
  const NoteDetailsStateError();
}

class NoteDetailsStateLoaded extends NoteDetailsState {
  final Note note;

  const NoteDetailsStateLoaded({required this.note}) : super();

  @override
  List<Object?> get props => <Object?>[note];
}
