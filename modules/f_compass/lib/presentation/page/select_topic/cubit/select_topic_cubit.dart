import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling.dart';
import 'package:d_compass/domain/model/chat_start_details.dart';
import 'package:d_compass/domain/model/chat_start_options.dart';
import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:d_compass/domain/model/intention.dart';
import 'package:d_compass/domain/model/topic.dart';
import 'package:d_compass/domain/service/chat_service.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_notes/domain/service/note_service.dart';
import 'package:d_paths/domain/service/path_service.dart';
import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:d_quotes/domain/service/quote_service.dart';
import 'package:f_compass/presentation/model/intention_extensions.dart';
import 'package:f_compass/presentation/model/topic_extensions.dart';
import 'package:f_compass/presentation/page/select_topic/cubit/select_topic_presentation_event.dart';
import 'package:f_compass/presentation/page/select_topic/cubit/select_topic_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class SelectTopicCubit extends DorCubit<SelectTopicState>
    with BlocPresentationMixin<SelectTopicState, SelectTopicPresentationEvent> {
  final ChatService _chatService;
  final AnalyticsService analyticsService;
  final NoteService noteService;
  final PathService pathService;
  final QuoteService quoteService;

  SelectTopicCubit(
    this._chatService,
    this.analyticsService,
    this.noteService,
    this.pathService,
    this.quoteService,
  ) : super(const SelectTopicStateLoading());

  StreamSubscription<NoteEvent>? _noteEventSubscription;
  StreamSubscription<PathEvent>? _pathEventSubscription;

  Future<void> init(DateTime date) async {
    _noteEventSubscription ??= noteService.getRefreshStream().listen((NoteEvent event) {
      if (event == NoteEvent.refresh) {
        loadOptions(date);
      }
    });
    _pathEventSubscription ??= pathService.getRefreshStream().listen((PathEvent event) {
      if (event == PathEvent.refresh) {
        loadOptions(date);
      }
    });
    await loadOptions(date);
  }

  Future<void> loadOptions(DateTime date) async {
    emit(const SelectTopicStateLoading());
    final Either<HttpError, ChatStartOptions> result = await _chatService.getChatStartOptions(date);
    result.fold(
      (_) {
        emit(const SelectTopicStateError());
      },
      (ChatStartOptions options) {
        emit(SelectTopicStateLoaded(options: options));
      },
    );
  }

  Future<void> _startConversation(Intention intention, ChatStartDetails details) async {
    final SelectTopicState cachedState = state;
    emit(const SelectTopicStateLoading());
    final Either<GenericError, CompassChat> result = await _chatService.startChat(intention, details);
    unawaited(_logChatStarted(intention, details.topic));
    result.fold(
      (_) {
        emit(cachedState);
        emitPresentation(const SelectTopicError());
      },
      (CompassChat chat) {
        emit(cachedState);
        emitPresentation(SelectTopicSuccess(chat));
      },
    );
  }

  Future<void> startConversationAboutQuote(Intention intention, Topic topic) async {
    final Either<HttpError, DailyQuote> quoteResult = await quoteService.getDailyQuote();

    return quoteResult.fold(
      (_) {
        emitPresentation(const SelectTopicError());
      },
      (DailyQuote quote) async {
        final ChatStartDetails details = ChatStartDetails.quote(topic: topic, quoteId: quote.id);
        await _startConversation(intention, details);
      },
    );
  }

  Future<void> startOpenQuestionConversation(Intention intention, Topic topic) async {
    final ChatStartDetails details = ChatStartDetails.basic(topic: topic);
    return _startConversation(intention, details);
  }

  Future<void> startConversationAboutNote(Intention intention, Topic topic, String noteId) async {
    final ChatStartDetails details = ChatStartDetails.note(topic: topic, noteId: noteId);
    return _startConversation(intention, details);
  }

  Future<void> startConversationAboutCalendarEvent(Intention intention, Topic topic, DateTime date) async {
    final ChatStartDetails details = ChatStartDetails.calendarEvent(topic: topic, date: date);
    return _startConversation(intention, details);
  }

  Future<void> startConversationAboutPath(Intention intention, Topic topic, String pathId) async {
    final ChatStartDetails details = ChatStartDetails.path(topic: topic, pathId: pathId);
    return _startConversation(intention, details);
  }

  Future<void> _logChatStarted(Intention intention, Topic topic) async {
    unawaited(
      analyticsService.logEvent(
        event: AnalyticsEventTypes.compassNewChatStarted,
        parameters: <String, Object>{
          AnalyticsEventParameterKeys.chatTopic: topic.toAnalyticsEventValue(),
          AnalyticsEventParameterKeys.intention: intention.toAnalyticsEventValue(),
        },
      ),
    );
    unawaited(
      analyticsService.logEvent(
        event: AnalyticsEventTypes.compassMessage,
        parameters: <String, Object>{
          AnalyticsEventParameterKeys.turnIndex: 0,
        },
      ),
    );
  }

  void logTopicSelected(Topic selectedTopic) => unawaited(
    analyticsService.logEvent(
      event: AnalyticsEventTypes.compassTopicSelected,
      parameters: <String, Object>{
        AnalyticsEventParameterKeys.chatTopic: selectedTopic.toAnalyticsEventValue(),
      },
    ),
  );

  @override
  Future<void> close() {
    _noteEventSubscription?.cancel();
    _pathEventSubscription?.cancel();
    return super.close();
  }
}
