import 'package:equatable/equatable.dart';

sealed class PathDetailsPresentationEvent extends Equatable {
  const PathDetailsPresentationEvent();
  @override
  List<Object?> get props => <Object?>[];
}

class PathDeleted extends PathDetailsPresentationEvent {
  const PathDeleted();
}

class PathError extends PathDetailsPresentationEvent {
  const PathError();
}