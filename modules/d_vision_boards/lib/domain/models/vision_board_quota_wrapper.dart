import 'package:equatable/equatable.dart';
import 'package:d_vision_boards/domain/models/vision_board_quota.dart';

class VisionBoardQuotaWrapper extends Equatable {
  final VisionBoardQuota create;

  const VisionBoardQuotaWrapper({required this.create});

  @override
  List<Object> get props => <Object>[create];
}

