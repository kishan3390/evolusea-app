import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story_detail.dart';
import 'package:d_wisdom_stories/domain/service/wisdom_stories_service.dart';
import 'package:f_wisdom_stories/presentation/pages/wisdom_stories_detail/cubit/wisdom_stories_detail_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class WisdomStoriesDetailCubit extends DorCubit<WisdomStoriesDetailState> {
  final WisdomStoriesService _wisdomStoriesService;

  WisdomStoriesDetailCubit(this._wisdomStoriesService) : super(const WisdomStoriesDetailStateLoading());

  Future<void> init({required String storyId}) async {
    emit(const WisdomStoriesDetailStateLoading());
    final Either<HttpError, WisdomStoryDetail> result = await _wisdomStoriesService.getWisdomStoryDetail(storyId);
    result.fold(
      (HttpError error) => emit(const WisdomStoriesDetailStateError()),
      (WisdomStoryDetail wisdomStory) {
        emit(WisdomStoriesDetailStateLoaded(wisdomStory: wisdomStory));
      },
    );
  }
}
