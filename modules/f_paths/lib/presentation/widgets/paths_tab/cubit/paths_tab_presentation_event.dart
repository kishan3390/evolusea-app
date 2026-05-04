import 'package:equatable/equatable.dart';

sealed class PathsTabPresentationEvent extends Equatable {
  const PathsTabPresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

final class PathsTabStatusUpdateFailure extends PathsTabPresentationEvent {
  const PathsTabStatusUpdateFailure();
}

final class PathsTabStatusCompleted extends PathsTabPresentationEvent {
  const PathsTabStatusCompleted();
}

final class PathsTabStatusRestored extends PathsTabPresentationEvent {
  const PathsTabStatusRestored();
}
