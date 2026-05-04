import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/constants.dart';
import 'package:core/utils/error_handling.dart';
import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_paths/domain/service/path_service.dart';
import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:d_quotes/domain/model/quote_quota.dart';
import 'package:d_quotes/domain/model/quote_quota_wrapper.dart';
import 'package:d_quotes/domain/service/quote_service.dart';
import 'package:d_notes/domain/service/note_service.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:d_wisdom_stories/domain/service/wisdom_stories_service.dart';
import 'package:f_home/presentation/page/home_cubit/home_presentation_event.dart';
import 'package:f_home/presentation/page/home_cubit/home_state.dart';
import 'package:injectable/injectable.dart';
import 'package:share_plus/share_plus.dart';
import 'package:d_payments/domain/service/payment_service.dart';

@injectable
class HomeCubit extends DorCubit<HomeState> with BlocPresentationMixin<HomeState, HomePresentationEvent> {
  final AnalyticsService _analyticsService;
  final QuoteService _quoteService;
  final NoteService _noteService;
  final PathService _pathService;
  final WisdomStoriesService _wisdomStoriesService;
  final PaymentService _paymentService;

  StreamSubscription<NoteEvent>? _noteEventSubscription;
  StreamSubscription<PathEvent>? _pathEventSubscription;
  StreamSubscription<PaymentEvent>? _paymentEventSubscription;

  HomeCubit(
    this._analyticsService,
    this._quoteService,
    this._noteService,
    this._pathService,
    this._wisdomStoriesService,
    this._paymentService,
  ) : super(const HomeStateLoading());

  late DailyQuote? _quote;
  late List<Note>? _notes;
  late List<UserPath>? _paths;
  late List<WisdomStory>? _wisdomStories;

  Future<void> init() async {
    emit(const HomeStateLoading());
    await Future.wait<void>(<Future<void>>[
      _loadQuote(),
      _loadNotes(),
      _loadPaths(),
      _loadWisdomStories(),
    ]);
    if (_quote == null || _notes == null || _paths == null || _wisdomStories == null) {
      emit(const HomeStateError());
    } else {
      final bool canAccessAllQuotes = await _canAccessAllQuotes();
      emit(
        HomeStateLoaded(
          quote: _quote,
          notes: _notes ?? <Note>[],
          paths: _paths ?? <UserPath>[],
          wisdomStories: _wisdomStories ?? <WisdomStory>[],
          isPremium: canAccessAllQuotes,
        ),
      );
    }
    // Listen to payment changes from other parts of the app
    _paymentEventSubscription = _paymentService.paymentStream.listen((PaymentEvent event) {
      if (event == PaymentEvent.premiumGranted || event == PaymentEvent.premiumRevoked) {
        emit(
          HomeStateLoaded(
            quote: _quote,
            notes: _notes ?? <Note>[],
            paths: _paths ?? <UserPath>[],
            wisdomStories: _wisdomStories ?? <WisdomStory>[],
            isPremium: event == PaymentEvent.premiumGranted,
          ),
        );
      }
    });

    // Listen to note changes from other parts of the app
    _noteEventSubscription ??= _noteService.getRefreshStream().listen((NoteEvent event) {
      if (event == NoteEvent.refresh) {
        unawaited(_refreshNotes());
      }
    });

    // Listen to path changes from other parts of the app
    _pathEventSubscription ??= _pathService.getRefreshStream().listen((PathEvent event) {
      if (event == PathEvent.refresh) {
        unawaited(_refreshPaths());
      }
    });
  }

  Future<DailyQuote?> _loadQuote() async => (await _quoteService.getDailyQuote()).fold(
    (HttpError error) {
      _quote = null;
      return null;
    },
    (DailyQuote quote) {
      _quote = quote;
      return quote;
    },
  );

  Future<List<Note>?> _loadNotes() async => (await _noteService.getHomeNotes()).fold(
    (HttpError error) {
      _notes = null;
      return null;
    },
    (List<Note> notes) {
      _notes = notes;
      return notes;
    },
  );

  Future<List<UserPath>?> _loadPaths() async =>
      (await _pathService.getPaths(
        page: 1,
        perPage: 30,
        createdFrom: DateTime.now().startOfDay,
        createdTo: DateTime.now().endOfDay,
      )).fold(
        (HttpError error) {
          _paths = null;
          return null;
        },
        (DorPaginatedList<UserPath> paginatedPaths) {
          _paths = paginatedPaths.items.where((UserPath path) => path.createdAt.isSameDate(DateTime.now())).toList();
          return _paths;
        },
      );

  Future<List<WisdomStory>?> _loadWisdomStories() async =>
      (await _wisdomStoriesService.getWisdomStories(page: 1, perPage: 10)).fold(
        (HttpError error) {
          _wisdomStories = null;
          return null;
        },
        (DorPaginatedList<WisdomStory> paginatedStories) {
          _wisdomStories = paginatedStories.items;
          return _wisdomStories;
        },
      );

  Future<bool> _canAccessAllQuotes() async {
    final Either<HttpError, QuoteQuotaWrapper> accessResult = await _quoteService.getQuoteQuota();
    return accessResult.fold(
      (HttpError error) => false,
      (QuoteQuotaWrapper quoteQuotaWrapper) =>
          quoteQuotaWrapper.read.isAllowed && quoteQuotaWrapper.read.range == QuoteQuotaRange.all,
    );
  }

  Future<void> _refreshNotes() async {
    await _loadNotes();
    if (state is HomeStateLoaded) {
      final HomeStateLoaded currentState = state as HomeStateLoaded;
      emit(
        HomeStateLoaded(
          quote: currentState.quote,
          notes: _notes ?? <Note>[],
          paths: currentState.paths,
          wisdomStories: currentState.wisdomStories,
          isPremium: currentState.isPremium,
        ),
      );
    }
  }

  Future<void> _refreshPaths() async {
    await _loadPaths();
    if (state is HomeStateLoaded) {
      final HomeStateLoaded currentState = state as HomeStateLoaded;
      emit(
        HomeStateLoaded(
          quote: currentState.quote,
          notes: currentState.notes,
          paths: _paths ?? <UserPath>[],
          wisdomStories: currentState.wisdomStories,
          isPremium: currentState.isPremium,
        ),
      );
    }
  }

  Future<void> refresh() async => init();

  Future<void> completePath({required String pathId}) async {
    final Either<HttpError, UserPath> result = await _pathService.completePath(pathId);
    await result.fold(
      (HttpError error) async => emitPresentation(const HomePathCompletionErrorEvent()),
      (UserPath path) async => _refreshPaths(),
    );
  }

  Future<void> restorePath({required String pathId}) async {
    final Either<HttpError, UserPath> result = await _pathService.restorePath(pathId);
    await result.fold(
      (HttpError error) async => emitPresentation(const HomePathRestorationErrorEvent()),
      (UserPath path) async => _refreshPaths(),
    );
  }

  Future<void> shareQuote(String fallback) async {
    const String appLink = Constants.quoteShareDomainUrl;

    if ((_quote?.content ?? fallback).isEmpty) {
      return emitPresentation(const HomeFailedToShareEvent());
    }

    final String shareText = '"${_quote?.content ?? fallback}"\n\n$appLink';
    final ShareParams params = ShareParams(text: shareText);
    await SharePlus.instance.share(params);

    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.quoteShared,
      ),
    );
  }

  @override
  Future<void> close() {
    _paymentEventSubscription?.cancel();
    _noteEventSubscription?.cancel();
    _pathEventSubscription?.cancel();
    return super.close();
  }
}
