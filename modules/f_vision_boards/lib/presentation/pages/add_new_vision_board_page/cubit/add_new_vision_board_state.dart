import 'package:d_vision_boards/domain/models/vision_board_details.dart';
import 'package:equatable/equatable.dart';

sealed class AddNewVisionBoardState extends Equatable {
  const AddNewVisionBoardState();

  @override
  List<Object> get props => <Object>[];
}

final class AddNewVisionBoardStateInitial extends AddNewVisionBoardState {
  const AddNewVisionBoardStateInitial();
}

final class AddNewVisionBoardStateLoadingDetails extends AddNewVisionBoardState {
  const AddNewVisionBoardStateLoadingDetails();
}

final class AddNewVisionBoardStateDetailsLoaded extends AddNewVisionBoardState {
  const AddNewVisionBoardStateDetailsLoaded({required this.visionBoardDetails});

  final VisionBoardDetails visionBoardDetails;

  @override
  List<Object> get props => <Object>[visionBoardDetails];
}

final class AddNewVisionBoardStateDetailsError extends AddNewVisionBoardState {
  const AddNewVisionBoardStateDetailsError();
}

final class AddNewVisionBoardStateLoading extends AddNewVisionBoardState {
  const AddNewVisionBoardStateLoading();
}
