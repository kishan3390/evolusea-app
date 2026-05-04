import 'package:equatable/equatable.dart';

sealed class HomePresentationEvent extends Equatable {
  const HomePresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

class HomeFailedToShareEvent extends HomePresentationEvent {
  const HomeFailedToShareEvent();
}

class HomePathCompletionErrorEvent extends HomePresentationEvent {
  const HomePathCompletionErrorEvent();
}

class HomePathRestorationErrorEvent extends HomePresentationEvent {
  const HomePathRestorationErrorEvent();
}
