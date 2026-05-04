import 'package:equatable/equatable.dart';

sealed class AddNewPathState extends Equatable {
  const AddNewPathState();

  @override
  List<Object> get props => <Object>[];
}

final class AddNewPathStateInitial extends AddNewPathState {
  const AddNewPathStateInitial();
}

final class AddNewPathStateLoading extends AddNewPathState {
  const AddNewPathStateLoading();
}
