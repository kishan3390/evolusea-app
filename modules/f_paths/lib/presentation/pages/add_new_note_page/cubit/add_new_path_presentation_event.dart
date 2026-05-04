import 'package:equatable/equatable.dart';

sealed class AddNewPathPresentationEvent extends Equatable {
  const AddNewPathPresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

final class AddNewPathSuccess extends AddNewPathPresentationEvent {
  const AddNewPathSuccess();
}

final class PathUpdated extends AddNewPathPresentationEvent {
  const PathUpdated();
}

final class AddNewPathFailure extends AddNewPathPresentationEvent {
  const AddNewPathFailure();
}
