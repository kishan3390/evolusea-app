import 'dart:async';

import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_bloc.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_event.dart';
import 'package:injectable/injectable.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:d_wisdom_stories/data/service/pagination/wisdom_stories_pagination_service.dart';

@injectable
class SelectMultipleWisdomStoriesCubit extends DorPaginatedPageBloc<WisdomStory> {
  final WisdomStoriesPaginationService _paginationService;
  final AnalyticsService _analyticsService;

  SelectMultipleWisdomStoriesCubit(this._paginationService, this._analyticsService) : super() {
    _logWisdomStoriesViewed();
  }

  void _logWisdomStoriesViewed() {
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.visionBoardWisdomStoriesViewed,
      ),
    );
  }

  @override
  DorPaginatedListLoader<WisdomStory> get listLoader => _paginationService;

  void refresh() {
    add(DorPaginatedPageRefreshEvent());
  }
}

