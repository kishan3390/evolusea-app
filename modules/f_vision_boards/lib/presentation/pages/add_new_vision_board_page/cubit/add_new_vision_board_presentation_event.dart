import 'package:equatable/equatable.dart';

sealed class AddNewVisionBoardPresentationEvent extends Equatable {
  const AddNewVisionBoardPresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

final class AddNewVisionBoardSuccess extends AddNewVisionBoardPresentationEvent {
  const AddNewVisionBoardSuccess();
}

final class AddNewVisionBoardFailure extends AddNewVisionBoardPresentationEvent {
  const AddNewVisionBoardFailure();
}

final class VisionBoardUpdated extends AddNewVisionBoardPresentationEvent {
  const VisionBoardUpdated();
}
