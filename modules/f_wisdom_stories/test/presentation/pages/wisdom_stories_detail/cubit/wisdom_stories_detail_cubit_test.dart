import 'package:bloc_test/bloc_test.dart';
import 'package:core/domain/enums/time_to_read.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story_detail.dart';
import 'package:d_wisdom_stories/domain/service/wisdom_stories_service.dart';
import 'package:f_wisdom_stories/presentation/pages/wisdom_stories_detail/cubit/wisdom_stories_detail_cubit.dart';
import 'package:f_wisdom_stories/presentation/pages/wisdom_stories_detail/cubit/wisdom_stories_detail_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'wisdom_stories_detail_cubit_test.mocks.dart';

@GenerateMocks(<Type>[
  WisdomStoriesService,
])
void main() {
  late WisdomStoriesService wisdomStoriesService;
  late WisdomStoriesDetailCubit cubit;

  setUp(() {
    wisdomStoriesService = MockWisdomStoriesService();
    cubit = WisdomStoriesDetailCubit(wisdomStoriesService);
  });

  const WisdomStoryDetail testWisdomStory = WisdomStoryDetail(
    id: '1',
    title: 'Test Story',
    imageUrl: 'https://example.com/image.jpg',
    timeToRead: TimeToRead.around5Min,
    isFree: true,
    content: 'This is a test wisdom story content.',
  );

  const String testStoryId = '1';

  group('init', () {
    blocTest<WisdomStoriesDetailCubit, WisdomStoriesDetailState>(
      'should emit WisdomStoriesDetailStateLoaded when getWisdomStoryDetail succeeds',
      build: () => cubit,
      setUp: () {
        when(wisdomStoriesService.getWisdomStoryDetail(testStoryId)).thenAnswer(
          (_) async => const Success<HttpError, WisdomStoryDetail>(testWisdomStory),
        );
      },
      act: (_) => cubit.init(storyId: testStoryId),
      expect: () => <WisdomStoriesDetailState>[
        const WisdomStoriesDetailStateLoading(),
        const WisdomStoriesDetailStateLoaded(wisdomStory: testWisdomStory),
      ],
      verify: (_) {
        verify(wisdomStoriesService.getWisdomStoryDetail(testStoryId)).called(1);
      },
    );

    blocTest<WisdomStoriesDetailCubit, WisdomStoriesDetailState>(
      'should emit WisdomStoriesDetailStateError when getWisdomStoryDetail fails',
      build: () => cubit,
      setUp: () {
        when(wisdomStoriesService.getWisdomStoryDetail(testStoryId)).thenAnswer(
          (_) async => const Failure<HttpError, WisdomStoryDetail>(ConnectionError()),
        );
      },
      act: (_) => cubit.init(storyId: testStoryId),
      expect: () => <WisdomStoriesDetailState>[
        const WisdomStoriesDetailStateLoading(),
        const WisdomStoriesDetailStateError(),
      ],
      verify: (_) {
        verify(wisdomStoriesService.getWisdomStoryDetail(testStoryId)).called(1);
      },
    );

    blocTest<WisdomStoriesDetailCubit, WisdomStoriesDetailState>(
      'should emit WisdomStoriesDetailStateError when getWisdomStoryDetail returns NotFoundError',
      build: () => cubit,
      setUp: () {
        when(wisdomStoriesService.getWisdomStoryDetail(testStoryId)).thenAnswer(
          (_) async => const Failure<HttpError, WisdomStoryDetail>(NotFoundError()),
        );
      },
      act: (_) => cubit.init(storyId: testStoryId),
      expect: () => <WisdomStoriesDetailState>[
        const WisdomStoriesDetailStateLoading(),
        const WisdomStoriesDetailStateError(),
      ],
      verify: (_) {
        verify(wisdomStoriesService.getWisdomStoryDetail(testStoryId)).called(1);
      },
    );
  });
}
