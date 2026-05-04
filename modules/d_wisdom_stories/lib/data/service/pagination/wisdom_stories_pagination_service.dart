import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/domain/pagination/model/dor_paginated_list_page.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_wisdom_stories/data/service/pagination/wisdom_stories_pagination_loader.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:d_wisdom_stories/domain/service/wisdom_stories_service.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:injectable/injectable.dart';

const int _defaultPerPage = 10;

@singleton
class WisdomStoriesPaginationService implements WisdomStoriesPaginationLoader {
  final WisdomStoriesService _wisdomStoriesService;

  WisdomStoriesPaginationService(this._wisdomStoriesService);

  List<WisdomStory> _wisdomStories = <WisdomStory>[];
  int _maxPage = 0;

  @override
  String get initialPageId => 1.toString();

  @override
  Future<DorPaginatedListPage<WisdomStory>> loadNextPage(String pageId) async {
    try {
      final int index = int.parse(pageId);
      final Either<HttpError, DorPaginatedList<WisdomStory>> wisdomStoriesResponse = await _wisdomStoriesService
          .getWisdomStories(
            page: index,
            perPage: _defaultPerPage,
          );

      wisdomStoriesResponse.fold(
        (HttpError error) => error,
        (DorPaginatedList<WisdomStory> wisdomStories) {
          _maxPage = wisdomStories.totalPages;
          _wisdomStories = List<WisdomStory>.from(wisdomStories.items, growable: false);
        },
      );

      return _generatePage(index);
    } catch (e) {
      Fimber.e('Error during loading wisdom stories', ex: e);
      rethrow;
    }
  }

  DorPaginatedListPage<WisdomStory> _generatePage(int page) => DorPaginatedListPage<WisdomStory>(
    pageId: page.toString(),
    items: _wisdomStories,
    nextPageId: page == _maxPage ? null : (page + 1).toString(),
  );
}
