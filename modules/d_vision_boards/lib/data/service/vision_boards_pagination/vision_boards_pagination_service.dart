import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/domain/pagination/model/dor_paginated_list_page.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_vision_boards/data/service/vision_boards_pagination/vision_boards_pagination_loader.dart';
import 'package:d_vision_boards/domain/models/vision_board_simple.dart';
import 'package:d_vision_boards/domain/service/vision_boards_service.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:injectable/injectable.dart';

const int _defaultPerPage = 10;

@singleton
class VisionBoardsPaginationService implements VisionBoardsPaginationLoader {
  final VisionBoardsService _visionBoardsService;

  VisionBoardsPaginationService(this._visionBoardsService);

  List<VisionBoardSimple> _visionBoards = <VisionBoardSimple>[];
  int _maxPage = 0;
  int maxItems = 0;

  @override
  String get initialPageId => 1.toString();

  @override
  Future<DorPaginatedListPage<VisionBoardSimple>> loadNextPage(String pageId) async {
    try {
      final int index = int.parse(pageId);
      final Either<HttpError, DorPaginatedList<VisionBoardSimple>> visionBoardsResponse = await _visionBoardsService
          .getVisionBoards(
            page: index,
            perPage: _defaultPerPage,
          );

      visionBoardsResponse.fold(
        (HttpError error) => error,
        (DorPaginatedList<VisionBoardSimple> visionBoards) {
          _maxPage = visionBoards.totalPages;
          maxItems = visionBoards.totalItems;
          _visionBoards = List<VisionBoardSimple>.from(visionBoards.items, growable: false);
        },
      );

      return _generatePage(index);
    } catch (e) {
      Fimber.e('Error during loading vision boards page', ex: e);
      rethrow;
    }
  }

  DorPaginatedListPage<VisionBoardSimple> _generatePage(int page) => DorPaginatedListPage<VisionBoardSimple>(
    pageId: page.toString(),
    items: _visionBoards,
    nextPageId: page == _maxPage ? null : (page + 1).toString(),
  );
}
