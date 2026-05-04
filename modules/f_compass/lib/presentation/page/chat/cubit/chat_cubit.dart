import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling.dart';
import 'package:d_compass/domain/model/chat_close_reason.dart';
import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:d_compass/domain/model/compass_chat_message.dart';
import 'package:d_compass/domain/service/chat_service.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:f_compass/presentation/page/chat/cubit/chat_presentation_event.dart';
import 'package:f_compass/presentation/page/chat/cubit/chat_state.dart';
import 'package:flutter_chat_core/src/models/message.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChatCubit extends DorCubit<ChatState> with BlocPresentationMixin<ChatState, ChatPresentationEvent> {
  final ChatService _chatService;
  final AnalyticsService analyticsService;

  ChatCubit(this._chatService, this.analyticsService) : super(const ChatStateLoading());

  late CompassChat _chat;

  Future<void> init({required String chatId}) async {
    emit(const ChatStateLoading());
    final Either<HttpError, CompassChat> result = await _chatService.getChat(chatId);
    result.fold(
      (HttpError error) => emit(const ChatStateError()),
      (CompassChat chat) {
        _chat = chat;
        emit(chat.isClosed ? ChatStateClosed(chat) : ChatStateTypingEnabled(chat));
        emitPresentation(ChatInitialized(chat));
      },
    );
  }

  Future<void> sendUserMessage({
    required String chatId,
    required TextMessage message,
  }) async {
    emit(ChatStateTypingDisabled(_chat));
    final Either<GenericError, CompassChat> result = await _chatService.sendMessage(
      chatId: chatId,
      content: message.text,
    );
    result.fold(
      (_) => emitPresentation(ChatMessageSentFailure(userMessage: message)),
      (CompassChat chat) async {
        final CompassChatMessage lastMessage = chat.messages.last;
        emitPresentation(
          ChatMessageSentSuccess(
            systemResponse: lastMessage,
            userMessage: message,
          ),
        );
        unawaited(
          analyticsService.logEvent(
            event: AnalyticsEventTypes.compassMessage,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.turnIndex: lastMessage.turnIndex,
            },
          ),
        );
        if (chat.isClosed) {
          emit(ChatStateClosed(_chat));
          if (chat.closeReason == ChatCloseReason.limitReached) {
            unawaited(
              analyticsService.logEvent(
                event: AnalyticsEventTypes.compassConversationClosedLimit,
              ),
            );
          }
        } else {
          emit(ChatStateTypingEnabled(_chat));
        }
      },
    );
  }

  void onMessageDiscarded() {
    emit(ChatStateTypingEnabled(_chat));
  }
}
