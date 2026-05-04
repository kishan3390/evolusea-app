import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_vision_boards/domain/models/vision_board_details.dart';
import 'package:d_vision_boards/domain/service/vision_boards_service.dart';
import 'package:f_vision_boards/presentation/pages/vision_board_details_page/cubit/vision_board_details_event.dart';
import 'package:f_vision_boards/presentation/pages/vision_board_details_page/cubit/vision_board_details_state.dart';
import 'package:injectable/injectable.dart';
import 'package:d_notes/domain/service/note_service.dart';
import 'package:d_paths/domain/service/path_service.dart';

@injectable
class VisionBoardDetailsCubit extends DorCubit<VisionBoardDetailsState>
    with BlocPresentationMixin<VisionBoardDetailsState, VisionBoardDetailsPresentationEvent> {
  final AnalyticsService _analyticsService;
  final VisionBoardsService _visionBoardsService;
  final NoteService _noteService;
  final PathService _pathService;

  VisionBoardDetailsCubit(
    this._analyticsService,
    this._visionBoardsService,
    this._noteService,
    this._pathService,
  ) : super(const VisionBoardDetailsStateLoading());

  late VisionBoardDetails _visionBoardDetails;
  StreamSubscription<NoteEvent>? _noteEventSubscription;
  StreamSubscription<PathEvent>? _pathEventSubscription;
  StreamSubscription<VisionBoardEvent>? _visionBoardEventSubscription;

  Future<void> init({required String visionBoardId}) async {
    emit(const VisionBoardDetailsStateLoading());
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.visionBoardViewed,
      ),
    );
    await loadVisionBoard(visionBoardId: visionBoardId);
    _noteEventSubscription = _noteService.getRefreshStream().listen((NoteEvent event) {
      if (event == NoteEvent.refresh) {
        loadVisionBoard(visionBoardId: visionBoardId);
      }
    });
    _pathEventSubscription = _pathService.getRefreshStream().listen((PathEvent event) {
      if (event == PathEvent.refresh) {
        loadVisionBoard(visionBoardId: visionBoardId);
      }
    });
    _visionBoardEventSubscription = _visionBoardsService.getRefreshStream().listen((VisionBoardEvent event) {
      if (event == VisionBoardEvent.refresh) {
        loadVisionBoard(visionBoardId: visionBoardId);
      }
    });
  }

  Future<void> loadVisionBoard({required String visionBoardId}) async {
    final Either<HttpError, VisionBoardDetails> result = await _visionBoardsService.getVisionBoardDetails(
      visionBoardId,
    );
    result.fold(
      (HttpError error) => emit(const VisionBoardDetailsStateError()),
      (VisionBoardDetails visionBoardDetails) {
        _visionBoardDetails = visionBoardDetails;
        emit(VisionBoardDetailsStateLoaded(visionBoardDetails: visionBoardDetails));
      },
    );
  }

  Future<void> refresh({required String visionBoardId}) async {
    emit(const VisionBoardDetailsStateLoading());
    await loadVisionBoard(visionBoardId: visionBoardId);
  }

  Future<void> deleteVisionBoard() async {
    final Either<HttpError, void> result = await _visionBoardsService.deleteVisionBoard(_visionBoardDetails.id);
    result.fold(
      (HttpError error) => emitPresentation(const VisionBoardDeleteError()),
      (void _) {
        unawaited(
          _analyticsService.logEvent(
            event: AnalyticsEventTypes.visionBoardDeleted,
          ),
        );
        emitPresentation(const VisionBoardDeleted());
      },
    );
  }

  @override
  Future<void> close() async {
    await _noteEventSubscription?.cancel();
    await _pathEventSubscription?.cancel();
    await _visionBoardEventSubscription?.cancel();
    return super.close();
  }
}
