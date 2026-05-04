import 'package:d_vision_boards/domain/models/vision_board_item_status.dart';
import 'package:equatable/equatable.dart';

class ItemWithStatus<T> extends Equatable {
  final String id;
  final VisionBoardItemStatus status;
  final T? data;

  const ItemWithStatus({
    required this.id,
    required this.status,
    this.data,
  });

  @override
  List<Object?> get props => <Object?>[id, status, data];
}

