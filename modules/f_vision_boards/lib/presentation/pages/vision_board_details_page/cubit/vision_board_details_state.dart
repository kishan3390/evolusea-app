import 'package:d_vision_boards/domain/models/vision_board_details.dart';
import 'package:equatable/equatable.dart';

sealed class VisionBoardDetailsState extends Equatable {
  const VisionBoardDetailsState();

  @override
  List<Object?> get props => <Object?>[];
}

class VisionBoardDetailsStateLoading extends VisionBoardDetailsState {
  const VisionBoardDetailsStateLoading();
}

class VisionBoardDetailsStateError extends VisionBoardDetailsState {
  const VisionBoardDetailsStateError();
}

class VisionBoardDetailsStateLoaded extends VisionBoardDetailsState {
  final VisionBoardDetails visionBoardDetails;

  const VisionBoardDetailsStateLoaded({required this.visionBoardDetails}) : super();

  @override
  List<Object?> get props => <Object?>[visionBoardDetails];
}

