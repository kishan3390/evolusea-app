import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/domain/pagination/model/dor_paginated_list_page.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_paths/domain/service/path_service.dart';
import 'package:d_paths/domain/service/paths_pagination/paths_pagination_loader.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:injectable/injectable.dart';

const int _defaultPerPage = 10;

@singleton
class PathsPaginationService implements PathsPaginationLoader {
  final PathService _pathService;

  PathsPaginationService(this._pathService);

  List<UserPath> _paths = <UserPath>[];
  int _maxPage = 0;

  @override
  String get initialPageId => 1.toString();

  @override
  Future<DorPaginatedListPage<UserPath>> loadNextPage(String pageId) async {
    try {
      final int index = int.parse(pageId);
      final Either<HttpError, DorPaginatedList<UserPath>> pathsResponse = await _pathService.getPaths(
        page: index,
        perPage: _defaultPerPage,
      );

      pathsResponse.fold(
        (HttpError error) => error,
        (DorPaginatedList<UserPath> paths) {
          _maxPage = paths.totalPages;
          _paths = List<UserPath>.from(paths.items, growable: false);
        },
      );

      return _generatePage(index);
    } catch (e) {
      Fimber.e('Error during loading paths page', ex: e);
      rethrow;
    }
  }

  DorPaginatedListPage<UserPath> _generatePage(int page) => DorPaginatedListPage<UserPath>(
    pageId: page.toString(),
    items: _paths,
    nextPageId: page == _maxPage ? null : (page + 1).toString(),
  );
}
