import 'package:bloc_test/bloc_test.dart';
import 'package:core/domain/pagination/model/dor_paginated_list_page.dart';
import 'package:d_quotes/data/service/pagination/quotes_pagination_service.dart';
import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_event.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_state.dart';
import 'package:f_quotes/presentation/pages/quotes_list/cubit/quotes_list_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'quotes_list_cubit_test.mocks.dart';

@GenerateMocks(<Type>[
  QuotesPaginationService,
])
void main() {
  late QuotesPaginationService paginationService;
  late QuotesListCubit cubit;

  setUp(() {
    paginationService = MockQuotesPaginationService();
    cubit = QuotesListCubit(paginationService);
  });

  final List<DailyQuote> testQuotes = <DailyQuote>[
    DailyQuote(
      id: '1',
      date: '2023-11-20',
      userProfileId: 'user123',
      language: 'en',
      belief: 'mindfulness',
      content: 'Test quote 1',
      createdAt: DateTime(2023, 11, 20),
      updatedAt: DateTime(2023, 11, 20),
    ),
    DailyQuote(
      id: '2',
      date: '2023-11-21',
      userProfileId: 'user123',
      language: 'en',
      belief: 'gratitude',
      content: 'Test quote 2',
      createdAt: DateTime(2023, 11, 21),
      updatedAt: DateTime(2023, 11, 21),
    ),
  ];

  final DorPaginatedListPage<DailyQuote> testPage = DorPaginatedListPage<DailyQuote>(
    pageId: '1',
    nextPageId: '2',
    items: testQuotes,
  );

  group('init', () {
    blocTest<QuotesListCubit, DorPaginatedPageState<DailyQuote>>(
      'should load first page when init event is added',
      build: () => cubit,
      setUp: () {
        when(paginationService.initialPageId).thenReturn('1');
        when(paginationService.loadNextPage('1')).thenAnswer(
          (_) async => testPage,
        );
      },
      act: (QuotesListCubit cubit) => cubit.add(DorPaginatedPageInitEvent()),
      expect: () => <DorPaginatedPageState<DailyQuote>>[
        const DorPaginatedPageState<DailyQuote>(loadedPages: <DorPaginatedListPage<DailyQuote>>[], isLoading: true),
        DorPaginatedPageState<DailyQuote>(loadedPages: <DorPaginatedListPage<DailyQuote>>[testPage], isLoading: false),
      ],
      verify: (_) {
        verify(paginationService.loadNextPage('1')).called(1);
      },
    );
  });

  group('loadNextPage', () {
    blocTest<QuotesListCubit, DorPaginatedPageState<DailyQuote>>(
      'should load next page when there is a nextPageId',
      build: () => cubit,
      seed: () => DorPaginatedPageState<DailyQuote>(
        loadedPages: <DorPaginatedListPage<DailyQuote>>[testPage],
        isLoading: false,
      ),
      setUp: () {
        final List<DailyQuote> secondPageQuotes = <DailyQuote>[
          DailyQuote(
            id: '3',
            date: '2023-11-22',
            userProfileId: 'user123',
            language: 'en',
            belief: 'peace',
            content: 'Test quote 3',
            createdAt: DateTime(2023, 11, 22),
            updatedAt: DateTime(2023, 11, 22),
          ),
        ];
        final DorPaginatedListPage<DailyQuote> secondPage = DorPaginatedListPage<DailyQuote>(
          pageId: '2',
          nextPageId: null,
          items: secondPageQuotes,
        );
        when(paginationService.loadNextPage('2')).thenAnswer(
          (_) async => secondPage,
        );
      },
      act: (QuotesListCubit cubit) => cubit.add(DorPaginatedPageLoadNextPageEvent()),
      expect: () => <DorPaginatedPageState<DailyQuote>>[
        DorPaginatedPageState<DailyQuote>(
          loadedPages: <DorPaginatedListPage<DailyQuote>>[testPage],
          isLoading: true,
        ),
        DorPaginatedPageState<DailyQuote>(
          loadedPages: <DorPaginatedListPage<DailyQuote>>[
            testPage,
            DorPaginatedListPage<DailyQuote>(
              pageId: '2',
              nextPageId: null,
              items: <DailyQuote>[
                DailyQuote(
                  id: '3',
                  date: '2023-11-22',
                  userProfileId: 'user123',
                  language: 'en',
                  belief: 'peace',
                  content: 'Test quote 3',
                  createdAt: DateTime(2023, 11, 22),
                  updatedAt: DateTime(2023, 11, 22),
                ),
              ],
            ),
          ],
          isLoading: false,
        ),
      ],
      verify: (_) {
        verify(paginationService.loadNextPage('2')).called(1);
      },
    );

    blocTest<QuotesListCubit, DorPaginatedPageState<DailyQuote>>(
      'should not load next page when there is no nextPageId',
      build: () => cubit,
      seed: () => DorPaginatedPageState<DailyQuote>(
        loadedPages: <DorPaginatedListPage<DailyQuote>>[
          DorPaginatedListPage<DailyQuote>(
            pageId: '1',
            nextPageId: null,
            items: testQuotes,
          ),
        ],
        isLoading: false,
      ),
      act: (QuotesListCubit cubit) => cubit.add(DorPaginatedPageLoadNextPageEvent()),
      expect: () => <DorPaginatedPageState<DailyQuote>>[],
    );
  });

  group('refresh', () {
    blocTest<QuotesListCubit, DorPaginatedPageState<DailyQuote>>(
      'should reload from first page when refresh event is added',
      build: () => cubit,
      seed: () => DorPaginatedPageState<DailyQuote>(
        loadedPages: <DorPaginatedListPage<DailyQuote>>[testPage],
        isLoading: false,
      ),
      setUp: () {
        when(paginationService.initialPageId).thenReturn('1');
        when(paginationService.loadNextPage('1')).thenAnswer(
          (_) async => testPage,
        );
      },
      act: (QuotesListCubit cubit) => cubit.add(DorPaginatedPageRefreshEvent()),
      expect: () => <DorPaginatedPageState<DailyQuote>>[
        DorPaginatedPageState<DailyQuote>(
          loadedPages: <DorPaginatedListPage<DailyQuote>>[testPage],
          isLoading: true,
        ),
        DorPaginatedPageState<DailyQuote>(
          loadedPages: <DorPaginatedListPage<DailyQuote>>[testPage],
          isLoading: false,
        ),
      ],
      verify: (_) {
        verify(paginationService.loadNextPage('1')).called(1);
      },
    );
  });
}
