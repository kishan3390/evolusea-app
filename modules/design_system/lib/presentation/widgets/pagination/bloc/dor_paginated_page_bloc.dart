import 'package:bloc_concurrency/bloc_concurrency.dart' show sequential;
import 'package:core/domain/pagination/model/dor_paginated_list_page.dart';
import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:core/utils/bloc/dor_bloc.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_event.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef EventHandler<Event, ListItem> =
    Future<void> Function(Event event, Emitter<DorPaginatedPageState<ListItem>> emit);

/// An abstract for a bloc that handles pagination.
///
/// It's a generic bloc that can be used to load a list of items from a service that implements [DorPaginatedListLoader].
///
/// In order to use it in conjunction with [DorPaginatedPage] you'll need to implement [DorPaginatedPageBloc] and
/// [DorPaginatedListLoader].
///
/// Your implementation of this class needs to override [listLoader] getter and can optionally override [customEventHandlers] if you need to handle custom events.
abstract class DorPaginatedPageBloc<ListItem> extends DorBloc<DorPaginatedPageEvent, DorPaginatedPageState<ListItem>> {
  DorPaginatedPageBloc({EventTransformer<DorPaginatedPageEvent>? eventTransformer})
    : super(
        DorPaginatedPageState<ListItem>(loadedPages: List<DorPaginatedListPage<ListItem>>.empty(), isLoading: true),
      ) {
    on<DorPaginatedPageEvent>(_onEvent, transformer: eventTransformer ?? sequential());
  }

  /// A map of custom event handlers.
  ///
  /// You can override this getter to handle custom events.
  @protected
  Map<CustomEvent, EventHandler<CustomEvent, ListItem>> customEventHandlers<
    CustomEvent extends DorPaginatedPageEvent
  >() => <CustomEvent, EventHandler<CustomEvent, ListItem>>{};

  /// A loader for the list of items.
  ///
  /// You need to override this getter to provide a loader service for your list.
  @protected
  DorPaginatedListLoader<ListItem> get listLoader;

  Future<void> _onEvent(DorPaginatedPageEvent event, Emitter<DorPaginatedPageState<ListItem>> emit) async {
    final EventHandler<DorPaginatedPageEvent, ListItem> handler = switch (event) {
      DorPaginatedPageInitEvent() => _handleInitEvent as EventHandler<DorPaginatedPageEvent, ListItem>,
      DorPaginatedPageLoadNextPageEvent() => _handleLoadNextPageEvent as EventHandler<DorPaginatedPageEvent, ListItem>,
      DorPaginatedPageRefreshEvent() => _handleRefreshEvent as EventHandler<DorPaginatedPageEvent, ListItem>,
      _ => customEventHandlers()[event]!,
    };
    await handler(event, emit);
  }

  Future<void> _handleInitEvent(covariant DorPaginatedPageInitEvent _, Emitter<DorPaginatedPageState<ListItem>> emit) =>
      _loadNextPage(true, emit);

  Future<void> _handleLoadNextPageEvent(
    covariant DorPaginatedPageLoadNextPageEvent _,
    Emitter<DorPaginatedPageState<ListItem>> emit,
  ) async {
    if (state.loadedPages.isNotEmpty && state.loadedPages.last.nextPageId != null) {
      await _loadNextPage(false, emit);
    }
  }

  Future<void> _handleRefreshEvent(
    covariant DorPaginatedPageRefreshEvent _,
    Emitter<DorPaginatedPageState<ListItem>> emit,
  ) => _loadNextPage(true, emit);

  Future<void> _loadNextPage(bool refresh, Emitter<DorPaginatedPageState<ListItem>> emit) async {
    emit(state.copyWith(isLoading: true));
    final String pageId = refresh || state.loadedPages.isEmpty || state.loadedPages.last.nextPageId == null
        ? listLoader.initialPageId
        : state.loadedPages.last.nextPageId!;
    final DorPaginatedListPage<ListItem> page = await listLoader.loadNextPage(pageId);
    emit(
      state.copyWith(
        loadedPages: <DorPaginatedListPage<ListItem>>[if (!refresh) ...state.loadedPages, page],
        isLoading: false,
      ),
    );
  }
}
