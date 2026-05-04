import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/extension/dio_error_extension.dart';
import 'package:d_wisdom_stories/data/data_source/wisdom_stories_api_data_source.dart';
import 'package:d_wisdom_stories/data/model/wisdom_stories_paginated_list_dto.dart';
import 'package:d_wisdom_stories/data/model/wisdom_story_detail_dto.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story_detail.dart';
import 'package:d_wisdom_stories/domain/service/wisdom_stories_service.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: WisdomStoriesService)
class WisdomStoriesServiceImpl implements WisdomStoriesService {
  final WisdomStoriesApiDataSource _wisdomStoriesApiDataSource;

  WisdomStoriesServiceImpl(this._wisdomStoriesApiDataSource);

  @override
  Future<Either<HttpError, DorPaginatedList<WisdomStory>>> getWisdomStories({
    required int page,
    required int perPage,
  }) async {
    try {
      final WisdomStoriesPaginatedListDto wisdomStoriesPaginatedListDto = await _wisdomStoriesApiDataSource
          .getWisdomStories(page, perPage);
      return Success<HttpError, DorPaginatedList<WisdomStory>>(wisdomStoriesPaginatedListDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, DorPaginatedList<WisdomStory>>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, WisdomStoryDetail>> getWisdomStoryDetail(String id) async {
    try {
      final WisdomStoryDetailDto wisdomStoryDetailDto = await _wisdomStoriesApiDataSource.getWisdomStoryDetail(id);
      return Success<HttpError, WisdomStoryDetail>(wisdomStoryDetailDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, WisdomStoryDetail>(e.handleException);
    }
  }
}
