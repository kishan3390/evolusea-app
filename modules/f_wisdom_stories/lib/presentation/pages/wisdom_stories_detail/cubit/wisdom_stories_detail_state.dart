import 'package:d_wisdom_stories/domain/model/wisdom_story_detail.dart';
import 'package:equatable/equatable.dart';

sealed class WisdomStoriesDetailState extends Equatable {
  const WisdomStoriesDetailState();

  @override
  List<Object?> get props => <Object?>[];
}

class WisdomStoriesDetailStateLoading extends WisdomStoriesDetailState {
  const WisdomStoriesDetailStateLoading();
}

class WisdomStoriesDetailStateError extends WisdomStoriesDetailState {
  const WisdomStoriesDetailStateError();
}

class WisdomStoriesDetailStateLoaded extends WisdomStoriesDetailState {
  final WisdomStoryDetail wisdomStory;

  const WisdomStoriesDetailStateLoaded({required this.wisdomStory}) : super();

  @override
  List<Object?> get props => <Object?>[wisdomStory];
}
