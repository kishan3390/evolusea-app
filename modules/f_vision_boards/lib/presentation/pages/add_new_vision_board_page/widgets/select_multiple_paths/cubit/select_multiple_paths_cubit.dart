import 'dart:async';

import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_bloc.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_event.dart';
import 'package:injectable/injectable.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_paths/domain/service/paths_pagination/paths_pagination_service.dart';

@injectable
class SelectMultiplePathsCubit extends DorPaginatedPageBloc<UserPath> {
  final PathsPaginationService _paginationService;
  final AnalyticsService _analyticsService;

  SelectMultiplePathsCubit(this._paginationService, this._analyticsService) : super() {
    _logPathsViewed();
  }

  void _logPathsViewed() {
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.visionBoardPathsViewed,
      ),
    );
  }

  @override
  DorPaginatedListLoader<UserPath> get listLoader => _paginationService;

  void refresh() {
    add(DorPaginatedPageRefreshEvent());
  }
}
