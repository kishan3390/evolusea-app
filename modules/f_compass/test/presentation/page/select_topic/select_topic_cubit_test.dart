import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_compass/domain/model/chat_start_options.dart';
import 'package:d_compass/domain/model/chat_status.dart';
import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:d_compass/domain/model/compass_chat_message.dart';
import 'package:d_compass/domain/model/intention.dart';
import 'package:d_compass/domain/model/speaker.dart';
import 'package:d_compass/domain/model/topic.dart';
import 'package:d_compass/domain/service/chat_service.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_notes/domain/service/note_service.dart';
import 'package:d_paths/domain/service/path_service.dart';
import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:d_quotes/domain/service/quote_service.dart';
import 'package:f_compass/presentation/page/select_topic/cubit/select_topic_cubit.dart';
import 'package:f_compass/presentation/page/select_topic/cubit/select_topic_presentation_event.dart';
import 'package:f_compass/presentation/page/select_topic/cubit/select_topic_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'select_topic_cubit_test.mocks.dart';

@GenerateMocks(<Type>[ChatService, AnalyticsService, NoteService, PathService, QuoteService])
void main() {
  late MockChatService chatService;
  late MockAnalyticsService analyticsService;
  late MockNoteService noteService;
  late MockPathService pathService;
  late MockQuoteService quoteService;
  late SelectTopicCubit cubit;

  final StreamController<NoteEvent> noteEventController = StreamController<NoteEvent>.broadcast();

  final StreamController<PathEvent> pathEventController = StreamController<PathEvent>.broadcast();

  setUp(() {
    chatService = MockChatService();
    analyticsService = MockAnalyticsService();
    noteService = MockNoteService();
    pathService = MockPathService();
    quoteService = MockQuoteService();

    cubit = SelectTopicCubit(chatService, analyticsService, noteService, pathService, quoteService);

    when(
      analyticsService.logEvent(event: anyNamed('event'), parameters: anyNamed('parameters')),
    ).thenAnswer((_) async => null);

    when(noteService.getRefreshStream()).thenAnswer((_) => noteEventController.stream);

    when(pathService.getRefreshStream()).thenAnswer((_) => pathEventController.stream);
  });

  tearDownAll(() {
    noteEventController.close();
    pathEventController.close();
  });

  final CompassChat chat = CompassChat(
    messages: <CompassChatMessage>[
      CompassChatMessage(
        content: 'hello',
        createdAt: DateTime.now(),
        turnIndex: 0,
        id: 'm1',
        speaker: Speaker.system,
      ),
    ],
    isClosed: false,
    id: 'chat-123',
    intention: Intention.balance,
    topic: Topic.openQuestion,
    turnsCount: 1,
    activeSpeaker: Speaker.system,
    status: ChatStatus.active,
    createdAt: DateTime.now(),
    closeReason: null,
  );

  const ChatStartOptions chatStartOptions = ChatStartOptions(
    isDailyQuoteAvailable: false,
    isPersonalNoteAvailable: false,
    isPathItemAvailable: false,
    isCalendarEventAvailable: false,
  );

  const ChatStartOptions chatStartOptionsUpdated = ChatStartOptions(
    isDailyQuoteAvailable: true,
    isPersonalNoteAvailable: true,
    isPathItemAvailable: true,
    isCalendarEventAvailable: true,
  );

  final DateTime date = DateTime(2025, 1, 1);

  group('init', () {
    setUp(() {
      when(
        chatService.getChatStartOptions(any),
      ).thenAnswer((_) async => const Success<HttpError, ChatStartOptions>(chatStartOptions));
    });

    test('subscribes to note service refresh stream', () async {
      await cubit.init(date);
      verify(noteService.getRefreshStream()).called(1);
      verify(pathService.getRefreshStream()).called(1);
    });

    test('calls loadOptions on note refresh event', () async {
      await cubit.init(date);

      when(
        chatService.getChatStartOptions(any),
      ).thenAnswer((_) async => const Success<HttpError, ChatStartOptions>(chatStartOptionsUpdated));

      noteEventController.add(NoteEvent.refresh);

      await cubit.stream.firstWhere((SelectTopicState state) => state is SelectTopicStateLoaded);

      expect(cubit.state, const SelectTopicStateLoaded(options: chatStartOptionsUpdated));
    });
  });

  group('loadOptions', () {
    blocTest<SelectTopicCubit, SelectTopicState>(
      'emits [loading, loaded] on success',
      build: () => cubit,
      setUp: () {
        when(
          chatService.getChatStartOptions(any),
        ).thenAnswer((_) async => const Success<HttpError, ChatStartOptions>(chatStartOptions));
      },
      act: (SelectTopicCubit cubit) => cubit.loadOptions(DateTime.now()),
      expect: () => <SelectTopicState>[
        const SelectTopicStateLoading(),
        const SelectTopicStateLoaded(options: chatStartOptions),
      ],
    );

    blocTest<SelectTopicCubit, SelectTopicState>(
      'emits [loading, error] on failure',
      build: () => cubit,
      setUp: () {
        when(
          chatService.getChatStartOptions(any),
        ).thenAnswer((_) async => const Failure<HttpError, ChatStartOptions>(UnknownHttpError(statusCode: 500)));
      },
      act: (SelectTopicCubit cubit) => cubit.loadOptions(DateTime.now()),
      expect: () => <SelectTopicState>[
        const SelectTopicStateLoading(),
        const SelectTopicStateError(),
      ],
    );
  });

  group('startConversation', () {
    blocTest<SelectTopicCubit, SelectTopicState>(
      'emits [loading, loaded] on success',
      build: () => cubit,
      setUp: () async {
        when(
          chatService.getChatStartOptions(any),
        ).thenAnswer((_) async => const Success<HttpError, ChatStartOptions>(chatStartOptions));

        when(chatService.startChat(any, any)).thenAnswer((_) async => Success<HttpError, CompassChat>(chat));
        await cubit.init(date);
      },
      act: (SelectTopicCubit cubit) => cubit.startOpenQuestionConversation(Intention.balance, Topic.openQuestion),
      expect: () => <SelectTopicState>[
        const SelectTopicStateLoading(),
        const SelectTopicStateLoaded(options: chatStartOptions),
      ],
    );

    test('emits SelectTopicSuccess presentation event on success', () async {
      when(
        chatService.getChatStartOptions(any),
      ).thenAnswer((_) async => const Success<HttpError, ChatStartOptions>(chatStartOptions));

      when(chatService.startChat(any, any)).thenAnswer((_) async => Success<HttpError, CompassChat>(chat));
      await cubit.init(date);

      expect(cubit.presentation, emits(isA<SelectTopicSuccess>()));

      await cubit.startOpenQuestionConversation(Intention.balance, Topic.openQuestion);
    });

    test('emits SelectTopicError presentation event on failure', () async {
      when(
        chatService.getChatStartOptions(any),
      ).thenAnswer((_) async => const Success<HttpError, ChatStartOptions>(chatStartOptions));

      when(
        chatService.startChat(any, any),
      ).thenAnswer((_) async => const Failure<HttpError, CompassChat>(UnknownHttpError(statusCode: 500)));
      await cubit.init(date);

      expect(cubit.presentation, emits(isA<SelectTopicError>()));

      await cubit.startOpenQuestionConversation(Intention.balance, Topic.openQuestion);
    });
  });

  group('startConversationAboutQuote', () {
    final DailyQuote dailyQuote = DailyQuote(
      id: 'quote-123',
      date: '2025-01-01',
      userProfileId: 'user-123',
      language: 'en',
      belief: 'Test Belief',
      content: 'Test quote content',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    blocTest<SelectTopicCubit, SelectTopicState>(
      'emits loading and restores previous state on success',
      build: () => cubit,
      setUp: () async {
        when(
          chatService.getChatStartOptions(any),
        ).thenAnswer((_) async => const Success<HttpError, ChatStartOptions>(chatStartOptions));

        when(quoteService.getDailyQuote()).thenAnswer((_) async => Success<HttpError, DailyQuote>(dailyQuote));

        when(chatService.startChat(any, any)).thenAnswer((_) async => Success<HttpError, CompassChat>(chat));
        await cubit.init(date);
      },
      act: (SelectTopicCubit cubit) => cubit.startConversationAboutQuote(Intention.balance, Topic.quote),
      expect: () => <SelectTopicState>[
        const SelectTopicStateLoading(),
        const SelectTopicStateLoaded(options: chatStartOptions),
      ],
      verify: (_) {
        verify(quoteService.getDailyQuote()).called(1);
        verify(chatService.startChat(any, any)).called(1);
      },
    );

    test('emits SelectTopicSuccess presentation event on success', () async {
      when(
        chatService.getChatStartOptions(any),
      ).thenAnswer((_) async => const Success<HttpError, ChatStartOptions>(chatStartOptions));

      when(quoteService.getDailyQuote()).thenAnswer((_) async => Success<HttpError, DailyQuote>(dailyQuote));

      when(chatService.startChat(any, any)).thenAnswer((_) async => Success<HttpError, CompassChat>(chat));
      await cubit.init(date);

      expect(cubit.presentation, emits(isA<SelectTopicSuccess>()));

      await cubit.startConversationAboutQuote(Intention.balance, Topic.quote);
    });

    test('emits SelectTopicError presentation event when getDailyQuote fails', () async {
      when(
        chatService.getChatStartOptions(any),
      ).thenAnswer((_) async => const Success<HttpError, ChatStartOptions>(chatStartOptions));

      when(
        quoteService.getDailyQuote(),
      ).thenAnswer((_) async => const Failure<HttpError, DailyQuote>(UnknownHttpError(statusCode: 500)));
      await cubit.init(date);

      expect(cubit.presentation, emits(isA<SelectTopicError>()));

      await cubit.startConversationAboutQuote(Intention.balance, Topic.quote);
    });

    test('emits SelectTopicError presentation event when startChat fails after getting quote', () async {
      when(
        chatService.getChatStartOptions(any),
      ).thenAnswer((_) async => const Success<HttpError, ChatStartOptions>(chatStartOptions));

      when(quoteService.getDailyQuote()).thenAnswer((_) async => Success<HttpError, DailyQuote>(dailyQuote));

      when(
        chatService.startChat(any, any),
      ).thenAnswer((_) async => const Failure<HttpError, CompassChat>(UnknownHttpError(statusCode: 500)));
      await cubit.init(date);

      expect(cubit.presentation, emits(isA<SelectTopicError>()));

      await cubit.startConversationAboutQuote(Intention.balance, Topic.quote);
    });
  });
}
