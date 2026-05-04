import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_vision_boards/domain/models/create_vision_board_request.dart';
import 'package:d_vision_boards/domain/models/vision_board_details.dart';
import 'package:d_vision_boards/domain/models/vision_board_simple.dart';
import 'package:d_vision_boards/domain/service/vision_boards_service.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_presentation_event.dart';
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddNewVisionBoardCubit extends DorCubit<AddNewVisionBoardState>
    with BlocPresentationMixin<AddNewVisionBoardState, AddNewVisionBoardPresentationEvent> {
  final AnalyticsService _analyticsService;
  final VisionBoardsService _visionBoardsService;

  AddNewVisionBoardCubit(this._analyticsService, this._visionBoardsService)
    : super(const AddNewVisionBoardStateInitial());

  Future<void> init({String? visionBoardId}) async {
    if (visionBoardId != null) {
      emit(const AddNewVisionBoardStateLoadingDetails());
      final Either<HttpError, VisionBoardDetails> result = await _visionBoardsService.getVisionBoardDetails(
        visionBoardId,
      );
      result.fold(
        (HttpError error) => emit(const AddNewVisionBoardStateDetailsError()),
        (VisionBoardDetails visionBoardDetails) =>
            emit(AddNewVisionBoardStateDetailsLoaded(visionBoardDetails: visionBoardDetails)),
      );
    } else {
      emit(const AddNewVisionBoardStateInitial());
    }
  }

  VisionBoardDetails? get visionBoardDetails {
    final AddNewVisionBoardState state = this.state;
    if (state is AddNewVisionBoardStateDetailsLoaded) {
      return state.visionBoardDetails;
    }
    return null;
  }

  Future<void> createVisionBoard(CreateVisionBoardRequest request) async {
    emit(const AddNewVisionBoardStateLoading());
    final Either<HttpError, VisionBoardSimple> result = await _visionBoardsService.createVisionBoard(request);
    result.fold(
      (HttpError error) => emitPresentation(const AddNewVisionBoardFailure()),
      (VisionBoardSimple visionBoard) {
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.visionBoardCreated,
            parameters: <String, Object>{},
          ),
        );
        emitPresentation(const AddNewVisionBoardSuccess());
      },
    );
    emit(const AddNewVisionBoardStateInitial());
  }

  Future<void> updateVisionBoard(CreateVisionBoardRequest request, String visionBoardId) async {
    emit(const AddNewVisionBoardStateLoading());
    final Either<HttpError, VisionBoardSimple> result = await _visionBoardsService.updateVisionBoard(
      request,
      visionBoardId,
    );
    result.fold(
      (HttpError error) => emitPresentation(const AddNewVisionBoardFailure()),
      (VisionBoardSimple visionBoard) {
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.visionBoardEdited,
            parameters: <String, Object>{},
          ),
        );
        emitPresentation(const VisionBoardUpdated());
      },
    );
    emit(const AddNewVisionBoardStateInitial());
  }

  void logVisionBoardDiscarded({
    required bool hasTitleFilled,
    required bool hasDescriptionFilled,
    required bool hasSelectedPaths,
    required bool hasSelectedNotes,
    required bool hasSelectedWisdomStories,
  }) {
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.visionBoardDiscarded,
        parameters: <String, Object>{
          AnalyticsEventParameterKeys.hasTitleFilled: hasTitleFilled.toString(),
          AnalyticsEventParameterKeys.hasDescriptionFilled: hasDescriptionFilled.toString(),
          AnalyticsEventParameterKeys.hasSelectedPaths: hasSelectedPaths.toString(),
          AnalyticsEventParameterKeys.hasSelectedNotes: hasSelectedNotes.toString(),
          AnalyticsEventParameterKeys.hasSelectedWisdomStories: hasSelectedWisdomStories.toString(),
        },
      ),
    );
  }
}
