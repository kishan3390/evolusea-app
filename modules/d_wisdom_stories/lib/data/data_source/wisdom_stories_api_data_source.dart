import 'package:d_wisdom_stories/data/model/wisdom_stories_paginated_list_dto.dart';
import 'package:d_wisdom_stories/data/model/wisdom_story_detail_dto.dart';
import 'package:d_wisdom_stories/data/wisdom_stories_api_routes.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'wisdom_stories_api_data_source.g.dart';

@injectable
@RestApi()
abstract class WisdomStoriesApiDataSource {
  @factoryMethod
  factory WisdomStoriesApiDataSource(Dio dio) = _WisdomStoriesApiDataSource;

  @GET(WisdomStoriesApiRoutes.wisdomStories)
  Future<WisdomStoriesPaginatedListDto> getWisdomStories(
    @Query('page') int page,
    @Query('perPage') int perPage,
  );

  @GET(WisdomStoriesApiRoutes.wisdomStoryDetail)
  Future<WisdomStoryDetailDto> getWisdomStoryDetail(@Path('id') String id);
}
