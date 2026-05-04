import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_paths/domain/models/create_path_request.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_paths/domain/service/path_service.dart';
import 'package:f_paths/presentation/pages/add_new_note_page/cubit/add_new_path_presentation_event.dart';
import 'package:f_paths/presentation/pages/add_new_note_page/cubit/add_new_path_state.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';

import 'package:injectable/injectable.dart';

@injectable
class AddNewPathCubit extends DorCubit<AddNewPathState>
    with BlocPresentationMixin<AddNewPathState, AddNewPathPresentationEvent> {
  final AnalyticsService _analyticsService;
  final PathService _pathService;

  AddNewPathCubit(this._analyticsService, this._pathService) : super(const AddNewPathStateInitial()) {}

  bool _isEditMode = false;

  Future<void> init({required bool isEditMode}) async {
    _isEditMode = isEditMode;

    if (_isEditMode) {
      logPathEditViewed();
    } else {
      logPathCreateViewed();
    }
  }

  Future<void> createPath(CreatePathRequest request) async {
    emit(const AddNewPathStateLoading());
    final Either<HttpError, UserPath> result = await _pathService.createPath(request);
    result.fold(
      (HttpError error) => emitPresentation(const AddNewPathFailure()),
      (UserPath path) {
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.pathCreated,
          ),
        );
        emitPresentation(const AddNewPathSuccess());
      },
    );
    if (!isClosed) {
      emit(const AddNewPathStateInitial());
    }
  }

  Future<void> updatePath(CreatePathRequest request, String pathId) async {
    emit(const AddNewPathStateLoading());
    final Either<HttpError, UserPath> result = await _pathService.updatePath(request, pathId);
    result.fold(
      (HttpError error) => emitPresentation(const AddNewPathFailure()),
      (UserPath path) {
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.pathEdited,
          ),
        );
        emitPresentation(const PathUpdated());
      },
    );
    if (!isClosed) {
      emit(const AddNewPathStateInitial());
    }
  }

  void logPathDiscarded() => unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.pathDiscarded));

  void logPathCreateViewed() => unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.pathCreateViewed));

  void logPathEditViewed() => unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.pathEditViewed));
}
