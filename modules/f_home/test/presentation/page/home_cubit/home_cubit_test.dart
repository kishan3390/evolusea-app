import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:core/domain/enums/mood.dart';
import 'package:core/domain/enums/path_status.dart';
import 'package:core/domain/enums/time_to_read.dart';
import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_notes/domain/service/note_service.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_paths/domain/service/path_service.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:d_quotes/domain/model/quote_quota.dart';
import 'package:d_quotes/domain/model/quote_quota_wrapper.dart';
import 'package:d_quotes/domain/service/quote_service.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:d_wisdom_stories/domain/service/wisdom_stories_service.dart';
import 'package:f_home/presentation/page/home_cubit/home_cubit.dart';
import 'package:f_home/presentation/page/home_cubit/home_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart' hide Fake;

import 'home_cubit_test.mocks.dart';

@GenerateMocks(<Type>[
  AnalyticsService,
  QuoteService,
  NoteService,
  PathService,
  WisdomStoriesService,
  PaymentService,
])
void main() {
  late AnalyticsService analyticsService;
  late QuoteService quoteService;
  late NoteService noteService;
  late PathService pathService;
  late WisdomStoriesService wisdomStoriesService;
  late PaymentService paymentService;
  late HomeCubit cubit;
  late StreamController<NoteEvent> noteEventController;
  late StreamController<PathEvent> pathEventController;
  late StreamController<PaymentEvent> paymentEventController;

  setUp(() {
    analyticsService = MockAnalyticsService();
    quoteService = MockQuoteService();
    noteService = MockNoteService();
    pathService = MockPathService();
    paymentService = MockPaymentService();
    wisdomStoriesService = MockWisdomStoriesService();
    noteEventController = StreamController<NoteEvent>.broadcast();
    pathEventController = StreamController<PathEvent>.broadcast();
    paymentEventController = StreamController<PaymentEvent>.broadcast();

    when(noteService.getRefreshStream()).thenAnswer((_) => noteEventController.stream);
    when(pathService.getRefreshStream()).thenAnswer((_) => pathEventController.stream);
    when(paymentService.paymentStream).thenAnswer((_) => paymentEventController.stream);

    cubit = HomeCubit(analyticsService, quoteService, noteService, pathService, wisdomStoriesService, paymentService);
  });

  tearDown(() {
    noteEventController.close();
    pathEventController.close();
    paymentEventController.close();
  });

  final DailyQuote testQuote = DailyQuote(
    id: '1',
    date: '2023-11-20',
    userProfileId: 'user123',
    language: 'en',
    belief: 'mindfulness',
    content: 'Test quote content',
    createdAt: DateTime(2023, 11, 20),
    updatedAt: DateTime(2023, 11, 20),
  );

  final List<Note> testNotes = <Note>[
    Note(
      id: 'note1',
      title: 'Test Note 1',
      description: 'Test description 1',
      mood: Mood.calm,
      anonymousSharingEnabled: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Note(
      id: 'note2',
      title: 'Test Note 2',
      description: 'Test description 2',
      mood: Mood.motivated,
      anonymousSharingEnabled: true,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ];

  final DateTime now = DateTime.now();
  final List<UserPath> testPaths = <UserPath>[
    UserPath(
      id: 'path1',
      title: 'Test Path 1',
      description: 'Test description 1',
      date: now,
      status: PathStatus.awaiting,
      createdAt: now, // Created today
      updatedAt: now,
    ),
    UserPath(
      id: 'path2',
      title: 'Test Path 2',
      description: 'Test description 2',
      date: now.add(const Duration(days: 1)),
      status: PathStatus.completed,
      createdAt: now, // Created today
      updatedAt: now,
    ),
  ];

  final DorPaginatedList<UserPath> paginatedPaths = DorPaginatedList<UserPath>(
    totalPages: 1,
    totalItems: testPaths.length,
    hasMore: false,
    items: testPaths,
  );

  final List<WisdomStory> testWisdomStories = <WisdomStory>[
    const WisdomStory(
      id: 'story1',
      title: 'Test Wisdom Story 1',
      imageUrl: 'https://example.com/image1.jpg',
      timeToRead: TimeToRead.around5Min,
      isFree: true,
    ),
    const WisdomStory(
      id: 'story2',
      title: 'Test Wisdom Story 2',
      imageUrl: 'https://example.com/image2.jpg',
      timeToRead: TimeToRead.min10,
      isFree: false,
    ),
  ];

  final DorPaginatedList<WisdomStory> paginatedStories = DorPaginatedList<WisdomStory>(
    totalPages: 1,
    totalItems: testWisdomStories.length,
    hasMore: false,
    items: testWisdomStories,
  );
  const QuoteQuota quoteQuota = QuoteQuota(isAllowed: true, range: QuoteQuotaRange.today);
  const QuoteQuotaWrapper quoteQuotaWrapper = QuoteQuotaWrapper(read: quoteQuota);

  group('init', () {
    test(
      'should emit HomeStateLoaded when getDailyQuote, getHomeNotes, getPaths and getWisdomStories succeed',
      () async {
        when(quoteService.getDailyQuote()).thenAnswer(
          (_) async => Success<HttpError, DailyQuote>(testQuote),
        );
        when(noteService.getHomeNotes()).thenAnswer(
          (_) async => Success<HttpError, List<Note>>(testNotes),
        );
        when(
          pathService.getPaths(
            page: 1,
            perPage: 30,
            dateFrom: anyNamed('dateFrom'),
            dateTo: anyNamed('dateTo'),
            createdFrom: anyNamed('createdFrom'),
            createdTo: anyNamed('createdTo'),
          ),
        ).thenAnswer(
          (_) async => Success<HttpError, DorPaginatedList<UserPath>>(paginatedPaths),
        );
        when(wisdomStoriesService.getWisdomStories(page: 1, perPage: 10)).thenAnswer(
          (_) async => Success<HttpError, DorPaginatedList<WisdomStory>>(paginatedStories),
        );
        when(quoteService.getQuoteQuota()).thenAnswer(
          (_) async => const Success<HttpError, QuoteQuotaWrapper>(quoteQuotaWrapper),
        );

        final List<HomeState> states = <HomeState>[];
        cubit.stream.listen(states.add);

        await cubit.init();
        await Future<void>.delayed(const Duration(milliseconds: 50));

        expect(states.length, 2);
        expect(states[0], isA<HomeStateLoading>());
        expect(states[1], isA<HomeStateLoaded>());

        final HomeStateLoaded loadedState = states[1] as HomeStateLoaded;
        expect(loadedState.quote, testQuote);
        expect(loadedState.notes.length, testNotes.length);
        expect(loadedState.paths.length, testPaths.length);
        expect(loadedState.wisdomStories.length, testWisdomStories.length);

        verify(quoteService.getDailyQuote()).called(1);
        verify(noteService.getHomeNotes()).called(1);
        verify(
          pathService.getPaths(
            page: 1,
            perPage: 30,
            dateFrom: anyNamed('dateFrom'),
            dateTo: anyNamed('dateTo'),
            createdFrom: anyNamed('createdFrom'),
            createdTo: anyNamed('createdTo'),
          ),
        ).called(1);
        verify(wisdomStoriesService.getWisdomStories(page: 1, perPage: 10)).called(1);
        verify(noteService.getRefreshStream()).called(1);
        verify(pathService.getRefreshStream()).called(1);
      },
    );

    test('should emit HomeStateError with empty notes, paths and stories when they fail', () async {
      when(quoteService.getDailyQuote()).thenAnswer(
        (_) async => Success<HttpError, DailyQuote>(testQuote),
      );
      when(noteService.getHomeNotes()).thenAnswer(
        (_) async => const Failure<HttpError, List<Note>>(ConnectionError()),
      );
      when(
        pathService.getPaths(
          page: 1,
          perPage: 30,
          dateFrom: anyNamed('dateFrom'),
          dateTo: anyNamed('dateTo'),
          createdFrom: anyNamed('createdFrom'),
          createdTo: anyNamed('createdTo'),
        ),
      ).thenAnswer(
        (_) async => const Failure<HttpError, DorPaginatedList<UserPath>>(ConnectionError()),
      );
      when(wisdomStoriesService.getWisdomStories(page: 1, perPage: 10)).thenAnswer(
        (_) async => const Failure<HttpError, DorPaginatedList<WisdomStory>>(ConnectionError()),
      );
      when(quoteService.getQuoteQuota()).thenAnswer(
        (_) async => const Success<HttpError, QuoteQuotaWrapper>(quoteQuotaWrapper),
      );

      final List<HomeState> states = <HomeState>[];
      cubit.stream.listen(states.add);

      await cubit.init();
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(states.length, 2);
      expect(states[0], isA<HomeStateLoading>());
      expect(states[1], isA<HomeStateError>());

      verify(quoteService.getDailyQuote()).called(1);
      verify(noteService.getHomeNotes()).called(1);
      verify(
        pathService.getPaths(
          page: 1,
          perPage: 30,
          dateFrom: anyNamed('dateFrom'),
          dateTo: anyNamed('dateTo'),
          createdFrom: anyNamed('createdFrom'),
          createdTo: anyNamed('createdTo'),
        ),
      ).called(1);
      verify(wisdomStoriesService.getWisdomStories(page: 1, perPage: 10)).called(1);
    });

    blocTest<HomeCubit, HomeState>(
      'should emit HomeStateError when all services fail',
      build: () => cubit,
      setUp: () {
        when(quoteService.getDailyQuote()).thenAnswer(
          (_) async => const Failure<HttpError, DailyQuote>(ConnectionError()),
        );
        when(noteService.getHomeNotes()).thenAnswer(
          (_) async => const Failure<HttpError, List<Note>>(ConnectionError()),
        );
        when(
          pathService.getPaths(
            page: 1,
            perPage: 30,
            dateFrom: anyNamed('dateFrom'),
            dateTo: anyNamed('dateTo'),
            createdFrom: anyNamed('createdFrom'),
            createdTo: anyNamed('createdTo'),
          ),
        ).thenAnswer(
          (_) async => const Failure<HttpError, DorPaginatedList<UserPath>>(ConnectionError()),
        );
        when(wisdomStoriesService.getWisdomStories(page: 1, perPage: 10)).thenAnswer(
          (_) async => const Failure<HttpError, DorPaginatedList<WisdomStory>>(ConnectionError()),
        );
      },
      act: (_) => cubit.init(),
      expect: () => <HomeState>[
        const HomeStateLoading(),
        const HomeStateError(),
      ],
      verify: (_) {
        verify(quoteService.getDailyQuote()).called(1);
        verify(noteService.getHomeNotes()).called(1);
        verify(
          pathService.getPaths(
            page: 1,
            perPage: 30,
            dateFrom: anyNamed('dateFrom'),
            dateTo: anyNamed('dateTo'),
            createdFrom: anyNamed('createdFrom'),
            createdTo: anyNamed('createdTo'),
          ),
        ).called(1);
        verify(wisdomStoriesService.getWisdomStories(page: 1, perPage: 10)).called(1);
      },
    );
  });

  group('refresh', () {
    test('should call init and emit HomeStateLoaded', () async {
      when(quoteService.getDailyQuote()).thenAnswer(
        (_) async => Success<HttpError, DailyQuote>(testQuote),
      );
      when(noteService.getHomeNotes()).thenAnswer(
        (_) async => Success<HttpError, List<Note>>(testNotes),
      );
      when(
        pathService.getPaths(
          page: 1,
          perPage: 30,
          dateFrom: anyNamed('dateFrom'),
          dateTo: anyNamed('dateTo'),
          createdFrom: anyNamed('createdFrom'),
          createdTo: anyNamed('createdTo'),
        ),
      ).thenAnswer(
        (_) async => Success<HttpError, DorPaginatedList<UserPath>>(paginatedPaths),
      );
      when(wisdomStoriesService.getWisdomStories(page: 1, perPage: 10)).thenAnswer(
        (_) async => Success<HttpError, DorPaginatedList<WisdomStory>>(paginatedStories),
      );
      when(quoteService.getQuoteQuota()).thenAnswer(
        (_) async => const Success<HttpError, QuoteQuotaWrapper>(quoteQuotaWrapper),
      );

      final List<HomeState> states = <HomeState>[];
      cubit.stream.listen(states.add);

      await cubit.refresh();
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(states.length, 2);
      expect(states[0], isA<HomeStateLoading>());
      expect(states[1], isA<HomeStateLoaded>());

      final HomeStateLoaded loadedState = states[1] as HomeStateLoaded;
      expect(loadedState.quote, testQuote);
      expect(loadedState.notes.length, testNotes.length);
      expect(loadedState.paths.length, testPaths.length);
      expect(loadedState.wisdomStories.length, testWisdomStories.length);

      verify(quoteService.getDailyQuote()).called(1);
      verify(noteService.getHomeNotes()).called(1);
      verify(
        pathService.getPaths(
          page: 1,
          perPage: 30,
          dateFrom: anyNamed('dateFrom'),
          dateTo: anyNamed('dateTo'),
          createdFrom: anyNamed('createdFrom'),
          createdTo: anyNamed('createdTo'),
        ),
      ).called(1);
      verify(wisdomStoriesService.getWisdomStories(page: 1, perPage: 10)).called(1);
    });
  });

  group('note refresh stream', () {
    test('should refresh notes when NoteEvent.refresh is received', () async {
      when(quoteService.getDailyQuote()).thenAnswer(
        (_) async => Success<HttpError, DailyQuote>(testQuote),
      );
      when(noteService.getHomeNotes()).thenAnswer(
        (_) async => Success<HttpError, List<Note>>(testNotes),
      );
      when(
        pathService.getPaths(
          page: 1,
          perPage: 30,
          dateFrom: anyNamed('dateFrom'),
          dateTo: anyNamed('dateTo'),
          createdFrom: anyNamed('createdFrom'),
          createdTo: anyNamed('createdTo'),
        ),
      ).thenAnswer(
        (_) async => Success<HttpError, DorPaginatedList<UserPath>>(paginatedPaths),
      );
      when(wisdomStoriesService.getWisdomStories(page: 1, perPage: 10)).thenAnswer(
        (_) async => Success<HttpError, DorPaginatedList<WisdomStory>>(paginatedStories),
      );
      when(quoteService.getQuoteQuota()).thenAnswer(
        (_) async => const Success<HttpError, QuoteQuotaWrapper>(quoteQuotaWrapper),
      );

      await cubit.init();
      await Future<void>.delayed(const Duration(milliseconds: 50));

      // Verify init worked correctly
      expect(cubit.state, isA<HomeStateLoaded>());
      final HomeStateLoaded initialState = cubit.state as HomeStateLoaded;
      expect(initialState.notes.length, testNotes.length);

      // Simulate a note being added from another part of the app
      noteEventController.add(NoteEvent.refresh);
      await Future<void>.delayed(const Duration(milliseconds: 200));

      // Verify the refresh stream listener triggered a refresh
      verify(noteService.getHomeNotes()).called(2); // Once in init, once in refresh

      // Verify state is still loaded with notes
      expect(cubit.state, isA<HomeStateLoaded>());
      final HomeStateLoaded refreshedState = cubit.state as HomeStateLoaded;
      expect(refreshedState.quote, testQuote);
      expect(refreshedState.notes.length, testNotes.length);
      expect(refreshedState.paths.length, testPaths.length);
      expect(refreshedState.wisdomStories.length, testWisdomStories.length);
    });
  });

  group('path refresh stream', () {
    test('should refresh paths when PathEvent.refresh is received', () async {
      when(quoteService.getDailyQuote()).thenAnswer(
        (_) async => Success<HttpError, DailyQuote>(testQuote),
      );
      when(noteService.getHomeNotes()).thenAnswer(
        (_) async => Success<HttpError, List<Note>>(testNotes),
      );
      when(
        pathService.getPaths(
          page: 1,
          perPage: 30,
          dateFrom: anyNamed('dateFrom'),
          dateTo: anyNamed('dateTo'),
          createdFrom: anyNamed('createdFrom'),
          createdTo: anyNamed('createdTo'),
        ),
      ).thenAnswer(
        (_) async => Success<HttpError, DorPaginatedList<UserPath>>(paginatedPaths),
      );
      when(wisdomStoriesService.getWisdomStories(page: 1, perPage: 10)).thenAnswer(
        (_) async => Success<HttpError, DorPaginatedList<WisdomStory>>(paginatedStories),
      );
      when(quoteService.getQuoteQuota()).thenAnswer(
        (_) async => const Success<HttpError, QuoteQuotaWrapper>(quoteQuotaWrapper),
      );

      await cubit.init();
      await Future<void>.delayed(const Duration(milliseconds: 50));

      // Verify init worked correctly
      expect(cubit.state, isA<HomeStateLoaded>());
      final HomeStateLoaded initialState = cubit.state as HomeStateLoaded;
      expect(initialState.paths.length, testPaths.length);

      // Simulate a path being added from another part of the app
      pathEventController.add(PathEvent.refresh);
      await Future<void>.delayed(const Duration(milliseconds: 200));

      // Verify the refresh stream listener triggered a refresh
      verify(
        pathService.getPaths(
          page: 1,
          perPage: 30,
          dateFrom: anyNamed('dateFrom'),
          dateTo: anyNamed('dateTo'),
          createdFrom: anyNamed('createdFrom'),
          createdTo: anyNamed('createdTo'),
        ),
      ).called(2); // Once in init, once in refresh

      // Verify state is still loaded with paths
      expect(cubit.state, isA<HomeStateLoaded>());
      final HomeStateLoaded refreshedState = cubit.state as HomeStateLoaded;
      expect(refreshedState.quote, testQuote);
      expect(refreshedState.notes.length, testNotes.length);
      expect(refreshedState.paths.length, testPaths.length);
      expect(refreshedState.wisdomStories.length, testWisdomStories.length);
    });
  });
}
