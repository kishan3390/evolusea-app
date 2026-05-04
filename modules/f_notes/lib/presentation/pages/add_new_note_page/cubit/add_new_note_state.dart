import 'package:equatable/equatable.dart';

sealed class AddNewNoteState extends Equatable {
  const AddNewNoteState();

  @override
  List<Object> get props => <Object>[];
}

final class AddNewNoteStateInitial extends AddNewNoteState {
  const AddNewNoteStateInitial();
}

final class AddNewNoteStateLoading extends AddNewNoteState {
  const AddNewNoteStateLoading();
}
