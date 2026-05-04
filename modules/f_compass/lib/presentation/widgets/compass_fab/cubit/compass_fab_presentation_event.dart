import 'package:d_compass/domain/model/compass_chat.dart';

sealed class CompassFabPresentationEvent {
  const CompassFabPresentationEvent();
}

class CompassFabFailure extends CompassFabPresentationEvent {
  const CompassFabFailure();
}

class CompassFabActiveChatNotFound extends CompassFabPresentationEvent {
  const CompassFabActiveChatNotFound();
}

class CompassFabActiveChatFound extends CompassFabPresentationEvent {
  final CompassChat chat;

  const CompassFabActiveChatFound(this.chat);
}

class CompassFabStartNewChat extends CompassFabPresentationEvent {
  const CompassFabStartNewChat();
}

class CompassFabChatQuotaReached extends CompassFabPresentationEvent {
  const CompassFabChatQuotaReached();
}

class CompassFabResumeChat extends CompassFabPresentationEvent {
  final CompassChat chat;

  const CompassFabResumeChat(this.chat);
}