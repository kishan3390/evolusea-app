import 'package:d_compass/data/model/chat_dto.dart';
import 'package:d_compass/data/model/intention_topic_dto.dart';
import 'package:d_compass/domain/model/topic.dart';
import 'package:equatable/equatable.dart';

sealed class ChatStartDetails extends Equatable {
  final Topic topic;

  const ChatStartDetails({required this.topic});

  factory ChatStartDetails.quote({
    required Topic topic,
    required String quoteId,
  }) = ChatStartDetailsWithQuote;

  factory ChatStartDetails.note({
    required Topic topic,
    required String noteId,
  }) = ChatStartDetailsWithNote;

  factory ChatStartDetails.calendarEvent({
    required Topic topic,
    required DateTime date,
  }) = ChatStartDetailsWithCalendarEvent;

  factory ChatStartDetails.path({
    required Topic topic,
    required String pathId,
  }) = ChatStartDetailsWithPath;

  factory ChatStartDetails.basic({
    required Topic topic,
  }) = ChatStartDetailsBasic;

  @override
  List<Object> get props => <Object>[topic];
}

class ChatStartDetailsBasic extends ChatStartDetails {
  const ChatStartDetailsBasic({required Topic topic}) : super(topic: topic);
}

class ChatStartDetailsWithQuote extends ChatStartDetails {
  final String quoteId;

  const ChatStartDetailsWithQuote({
    required Topic topic,
    required this.quoteId,
  }) : super(topic: topic);

  @override
  List<Object> get props => <Object>[topic, quoteId];
}

class ChatStartDetailsWithNote extends ChatStartDetails {
  final String noteId;

  const ChatStartDetailsWithNote({
    required Topic topic,
    required this.noteId,
  }) : super(topic: topic);

  @override
  List<Object> get props => <Object>[topic, noteId];
}

class ChatStartDetailsWithCalendarEvent extends ChatStartDetails {
  final DateTime date;

  const ChatStartDetailsWithCalendarEvent({
    required Topic topic,
    required this.date,
  }) : super(topic: topic);

  @override
  List<Object> get props => <Object>[topic, date];
}

class ChatStartDetailsWithPath extends ChatStartDetails {
  final String pathId;

  const ChatStartDetailsWithPath({
    required Topic topic,
    required this.pathId,
  }) : super(topic: topic);

  @override
  List<Object> get props => <Object>[topic, pathId];
}

extension ChatStartDetailsToDtoMapper on ChatStartDetails {
  ChatStartDetailsDto toDto() => switch (this) {
    ChatStartDetailsBasic() => ChatStartDetailsDto(topic: topic.toDto()),
    ChatStartDetailsWithQuote(quoteId: final String quoteId) => ChatStartDetailsDto(
      topic: topic.toDto(),
      quoteId: quoteId,
    ),
    ChatStartDetailsWithNote(noteId: final String noteId) => ChatStartDetailsDto(
      topic: topic.toDto(),
      noteId: noteId,
    ),
    ChatStartDetailsWithCalendarEvent(date: final DateTime date) => ChatStartDetailsDto(
      topic: topic.toDto(),
      date: date,
    ),
    ChatStartDetailsWithPath(pathId: final String pathId) => ChatStartDetailsDto(
      topic: topic.toDto(),
      pathId: pathId,
    ),
  };
}
