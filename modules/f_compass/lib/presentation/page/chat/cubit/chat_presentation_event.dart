import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:equatable/equatable.dart';
import 'package:d_compass/domain/model/compass_chat_message.dart';
import 'package:flutter_chat_core/src/models/message.dart';

sealed class ChatPresentationEvent extends Equatable {
  const ChatPresentationEvent();
  @override
  List<Object?> get props => <Object?>[];
}

class ChatMessageSentSuccess extends ChatPresentationEvent {
  final CompassChatMessage systemResponse;
  final TextMessage userMessage;
  const ChatMessageSentSuccess({
    required this.systemResponse,
    required this.userMessage,
  });
  @override
  List<Object?> get props => <Object?>[systemResponse, userMessage];
}

class ChatMessageSentFailure extends ChatPresentationEvent {
  final TextMessage userMessage;
  const ChatMessageSentFailure({
    required this.userMessage,
  });
  @override
  List<Object?> get props => <Object?>[userMessage];
}

class ChatInitialized extends ChatPresentationEvent {
  final CompassChat chat;

  const ChatInitialized(this.chat);
}
