import 'package:equatable/equatable.dart';
import 'package:d_compass/domain/model/compass_chat.dart';

sealed class SelectTopicPresentationEvent extends Equatable {
  const SelectTopicPresentationEvent();
  @override
  List<Object?> get props => <Object?>[];
}

class SelectTopicError extends SelectTopicPresentationEvent {
  const SelectTopicError();
}

class SelectTopicSuccess extends SelectTopicPresentationEvent {
  final CompassChat chat;
  const SelectTopicSuccess(this.chat);
  @override
  List<Object?> get props => <Object?>[chat];
}
