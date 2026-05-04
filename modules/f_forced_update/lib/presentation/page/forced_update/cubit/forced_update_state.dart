import 'package:core/utils/error_handling/generic_error.dart';
import 'package:equatable/equatable.dart';

sealed class ForcedUpdateState extends Equatable {
  const ForcedUpdateState();

  @override
  List<Object> get props => <Object>[];
}

class ForcedUpdateStateInitial extends ForcedUpdateState {
  const ForcedUpdateStateInitial();
}

class ForcedUpdateStateUpdatedVersion extends ForcedUpdateState {
  const ForcedUpdateStateUpdatedVersion();
}

class ForcedUpdateStateError extends ForcedUpdateState {
  final GenericError failure;
  const ForcedUpdateStateError(this.failure);
}
