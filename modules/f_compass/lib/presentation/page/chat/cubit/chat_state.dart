import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:equatable/equatable.dart';

sealed class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object?> get props => <Object?>[];
}

class ChatStateLoading extends ChatState {
  const ChatStateLoading();
}

class ChatStateError extends ChatState {
  const ChatStateError();
}

class ChatStateTypingEnabled extends ChatState {
  final CompassChat chat;

  const ChatStateTypingEnabled(this.chat);

  @override
  List<Object> get props => <Object>[chat];
}

class ChatStateTypingDisabled extends ChatState {
  final CompassChat chat;

  const ChatStateTypingDisabled(this.chat);

  @override
  List<Object> get props => <Object>[chat];
}

class ChatStateClosed extends ChatState {
  final CompassChat chat;

  const ChatStateClosed(this.chat);

  @override
  List<Object> get props => <Object>[chat];
}
