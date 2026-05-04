import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/utils/error_handling.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story_detail.dart';

abstract class WisdomStoriesService {
  Future<Either<HttpError, DorPaginatedList<WisdomStory>>> getWisdomStories({
    required int page,
    required int perPage,
  });

  Future<Either<HttpError, WisdomStoryDetail>> getWisdomStoryDetail(String id);
}
