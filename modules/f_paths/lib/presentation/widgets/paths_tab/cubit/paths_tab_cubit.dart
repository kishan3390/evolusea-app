import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_paths/domain/service/path_service.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_event.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_state.dart';
import 'package:f_paths/presentation/widgets/paths_tab/cubit/paths_tab_presentation_event.dart';
import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:injectable/injectable.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_bloc.dart';
import 'package:d_paths/domain/service/paths_pagination/paths_pagination_service.dart';

@injectable
class PathsTabCubit extends DorPaginatedPageBloc<UserPath>
    with BlocPresentationMixin<DorPaginatedPageState<UserPath>, PathsTabPresentationEvent> {
  final PathsPaginationService _paginationService;
  final PathService _pathService;
  final AnalyticsService _analyticsService;

  PathsTabCubit(
    this._paginationService,
    this._pathService,
    this._analyticsService,
  ) : super() {
    init();
  }

  Future<void> init() async {
    unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.pathListViewed));
    await _pathService.getRefreshStream().listen((PathEvent event) {
      if (event == PathEvent.refresh) {
        refresh();
      }
    });
  }

  @override
  DorPaginatedListLoader<UserPath> get listLoader => _paginationService;

  void refresh() {
    add(DorPaginatedPageRefreshEvent());
  }

  Future<void> completePath({required String pathId}) async {
    final Either<HttpError, UserPath> result = await _pathService.completePath(pathId);
    result.fold(
      (HttpError error) => emitPresentation(const PathsTabStatusUpdateFailure()),
      (UserPath path) {
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.pathCompleted,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.screenName: AnalyticsEventParameterValues.pathTab,
            },
          ),
        );
        refresh();
        emitPresentation(const PathsTabStatusCompleted());
      },
    );
  }

  Future<void> restorePath({required String pathId}) async {
    final Either<HttpError, UserPath> result = await _pathService.restorePath(pathId);
    result.fold(
      (HttpError error) => emitPresentation(const PathsTabStatusUpdateFailure()),
      (UserPath path) {
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.pathRestored,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.screenName: AnalyticsEventParameterValues.pathTab,
            },
          ),
        );
        refresh();
        emitPresentation(const PathsTabStatusRestored());
      },
    );
  }
}
