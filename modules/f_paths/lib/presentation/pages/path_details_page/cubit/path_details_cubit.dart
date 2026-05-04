import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_paths/domain/service/path_service.dart';
import 'package:f_paths/presentation/pages/path_details_page/cubit/path_details_event.dart';
import 'package:f_paths/presentation/pages/path_details_page/cubit/path_details_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class PathDetailsCubit extends DorCubit<PathDetailsState>
    with BlocPresentationMixin<PathDetailsState, PathDetailsPresentationEvent> {
  final AnalyticsService _analyticsService;
  final PathService _pathService;

  PathDetailsCubit(this._analyticsService, this._pathService) : super(const PathDetailsStateLoading());

  UserPath? _path;

  Future<void> init({required String pathId}) async {
    emit(const PathDetailsStateLoading());
    final Either<HttpError, UserPath> result = await _pathService.getPath(pathId);
    result.fold(
      (HttpError error) {
        emitPresentation(const PathError());
        emit(const PathDetailsStateError());
      },
      (UserPath path) {
        _path = path;
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.pathViewed,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.pathId: path.id,
            },
          ),
        );
        emit(PathDetailsStateLoaded(path: _path!, isLoading: false));
      },
    );
  }

  Future<void> deletePath() async {
    if (_path == null) return;
    final Either<HttpError, void> result = await _pathService.deletePath(_path!.id);
    result.fold(
      (HttpError error) {
        emitPresentation(const PathError());
        emit(PathDetailsStateLoaded(path: _path!, isLoading: false));
      },
      (void _) {
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.pathDeleted,
          ),
        );
        emitPresentation(const PathDeleted());
      },
    );
  }

  Future<void> completePath() async {
    if (_path == null) return;
    emit(PathDetailsStateLoaded(path: _path!, isLoading: true));
    final Either<HttpError, UserPath> result = await _pathService.completePath(_path!.id);
    result.fold(
      (HttpError error) => emitPresentation(const PathError()),
      (UserPath path) {
        _path = path;
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.pathCompleted,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.screenName: AnalyticsEventParameterValues.pathDetails,
            },
          ),
        );
      },
    );
    emit(PathDetailsStateLoaded(path: _path!, isLoading: false));
  }

  Future<void> restorePath() async {
    if (_path == null) return;
    emit(PathDetailsStateLoaded(path: _path!, isLoading: true));
    final Either<HttpError, UserPath> result = await _pathService.restorePath(_path!.id);
    result.fold(
      (HttpError error) => emitPresentation(const PathError()),
      (UserPath path) {
        _path = path;
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.pathRestored,
            parameters: <String, Object>{
              AnalyticsEventParameterKeys.screenName: AnalyticsEventParameterValues.pathDetails,
            },
          ),
        );
      },
    );
    emit(PathDetailsStateLoaded(path: _path!, isLoading: false));
  }
}
