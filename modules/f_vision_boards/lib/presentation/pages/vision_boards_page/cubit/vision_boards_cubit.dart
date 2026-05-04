import 'dart:async';

import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:d_vision_boards/data/service/vision_boards_pagination/vision_boards_pagination_service.dart';
import 'package:d_vision_boards/domain/models/vision_board_simple.dart';
import 'package:d_vision_boards/domain/service/vision_boards_service.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_bloc.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_event.dart';
import 'package:injectable/injectable.dart';

@injectable
class VisionBoardsCubit extends DorPaginatedPageBloc<VisionBoardSimple> {
  final VisionBoardsPaginationService _paginationService;
  final VisionBoardsService _visionBoardsService;

  StreamSubscription<VisionBoardEvent>? _visionBoardEventSubscription;

  VisionBoardsCubit(
    this._paginationService,
    this._visionBoardsService,
  ) {
    init();
  }

  Future<void> init() async {
    _visionBoardEventSubscription = _visionBoardsService.getRefreshStream().listen((VisionBoardEvent event) {
      if (event == VisionBoardEvent.refresh) {
        refresh();
      }
    });
  }

  int get maxItems => _paginationService.maxItems;

  @override
  DorPaginatedListLoader<VisionBoardSimple> get listLoader => _paginationService;

  void refresh() {
    add(DorPaginatedPageRefreshEvent());
  }

  @override
  Future<void> close() {
    _visionBoardEventSubscription?.cancel();
    return super.close();
  }
}
