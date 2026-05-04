import 'package:equatable/equatable.dart';

sealed class DebugMenuPresentationEvent extends Equatable {
  const DebugMenuPresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

class DebugMenuError extends DebugMenuPresentationEvent {
  const DebugMenuError();
}
