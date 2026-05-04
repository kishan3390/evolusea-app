import 'package:equatable/equatable.dart';

sealed class VisionBoardDetailsPresentationEvent extends Equatable {
  const VisionBoardDetailsPresentationEvent();
  @override
  List<Object?> get props => <Object?>[];
}

class VisionBoardDeleted extends VisionBoardDetailsPresentationEvent {
  const VisionBoardDeleted();
}

class VisionBoardDeleteError extends VisionBoardDetailsPresentationEvent {
  const VisionBoardDeleteError();
}
