import 'package:bloc_test/bloc_test.dart';
import 'package:core/utils/error_handling.dart';
import 'package:d_compass/domain/model/chat_quota.dart';
import 'package:d_compass/domain/model/chat_quota_wrapper.dart';
import 'package:d_compass/domain/model/chat_status.dart';
import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:d_compass/domain/model/compass_chat_message.dart';
import 'package:d_compass/domain/model/intention.dart';
import 'package:d_compass/domain/model/speaker.dart';
import 'package:d_compass/domain/model/topic.dart';
import 'package:d_compass/domain/service/chat_service.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:f_compass/presentation/widgets/compass_fab/cubit/compass_fab_cubit.dart';
import 'package:f_compass/presentation/widgets/compass_fab/cubit/compass_fab_presentation_event.dart';
import 'package:f_compass/presentation/widgets/compass_fab/cubit/compass_fab_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'compass_fab_cubit_test.mocks.dart';

@GenerateMocks(<Type>[
  ChatService,
  AnalyticsService,
])
void main() {
  late CompassFabCubit cubit;

  late MockChatService mockChatService;
  late MockAnalyticsService mockAnalyticsService;

  setUp(() {
    mockChatService = MockChatService();
    mockAnalyticsService = MockAnalyticsService();

    cubit = CompassFabCubit(
      mockChatService,
      mockAnalyticsService,
    );

    when(
      mockAnalyticsService.logEvent(event: anyNamed('event'), parameters: anyNamed('parameters')),
    ).thenAnswer((_) async {});
  });

  final CompassChat chat = CompassChat(
    messages: <CompassChatMessage>[],
    isClosed: false,
    id: 'id',
    intention: Intention.balance,
    topic: Topic.openQuestion,
    turnsCount: 1,
    activeSpeaker: Speaker.user,
    status: ChatStatus.active,
    createdAt: DateTime(2025, 1, 1),
    closeReason: null,
  );

  const ChatQuota chatQuota = ChatQuota(isAllowed: true, limit: 10, remaining: 10);
  const ChatQuotaWrapper chatQuotaWrapper = ChatQuotaWrapper(create: chatQuota);

  group('tryOpenChat', () {
    blocTest<CompassFabCubit, CompassFabState>(
      'emits loading and idle states on success',
      build: () => cubit,
      setUp: () {
        when(mockChatService.getActiveChat()).thenAnswer((_) async => Success<HttpError, CompassChat?>(chat));

      },
      act: (_) => cubit.tryOpenChat(),
      expect: () => <CompassFabState>[
        const CompassFabLoading(),
        const CompassFabIdle(),
      ],
    );

    blocTest<CompassFabCubit, CompassFabState>(
      'emits loading and idle states on error',
      build: () => cubit,
      setUp: () {
        when(
          mockChatService.getActiveChat(),
        ).thenAnswer((_) async => const Failure<HttpError, CompassChat?>(BadRequestError()));
      },
      act: (_) => cubit.tryOpenChat(),
      expect: () => <CompassFabState>[
        const CompassFabLoading(),
        const CompassFabIdle(),
      ],
    );

    test('emits CompassFabFailure presentation event on error', () async {
      when(
        mockChatService.getActiveChat(),
      ).thenAnswer((_) async => const Failure<HttpError, CompassChat?>(BadRequestError()));

      expect(cubit.presentation, emits(isA<CompassFabFailure>()));

      await cubit.tryOpenChat();
    });

    test('emits CompassFabActiveChatFound presentation event when active chat exists', () async {
      when(
        mockChatService.getActiveChat(),
      ).thenAnswer((_) async => Success<HttpError, CompassChat?>(chat));

      expect(cubit.presentation, emits(isA<CompassFabActiveChatFound>()));

      await cubit.tryOpenChat();
    });

    test('emits CompassFabActiveChatFound presentation event when active chat does not exist', () async {
      when(
        mockChatService.getActiveChat(),
      ).thenAnswer((_) async => const Success<HttpError, CompassChat?>(null));

      when(
          mockChatService.getChatQuota(),
        ).thenAnswer((_) async => const Success<HttpError, ChatQuotaWrapper>(chatQuotaWrapper));

      expect(cubit.presentation, emits(isA<CompassFabActiveChatNotFound>()));

      await cubit.tryOpenChat();

      verify(
        mockAnalyticsService.logEvent(
          event: AnalyticsEventTypes.compassOpened,
          parameters: <String, Object>{
            AnalyticsEventParameterKeys.type: AnalyticsEventParameterValues.homeButton,
          },
        ),
      ).called(1);
    });
  });

  group('startNewChat', () {
    test('emits CompassFabFailure presentation event on error', () async {
      when(
        mockChatService.endChat(any),
      ).thenAnswer((_) async => const Failure<HttpError, void>(BadRequestError()));

      expect(cubit.presentation, emits(isA<CompassFabFailure>()));

      await cubit.startNewChat(chat);
    });

    test('emits CompassFabStartNewChat presentation event on success', () async {
      when(
        mockChatService.endChat(chat.id),
      ).thenAnswer((_) async => const Success<HttpError, void>(null));

      when(
          mockChatService.getChatQuota(),
        ).thenAnswer((_) async => const Success<HttpError, ChatQuotaWrapper>(chatQuotaWrapper));

      expect(cubit.presentation, emits(isA<CompassFabStartNewChat>()));

      await cubit.startNewChat(chat);

      verify(
        mockAnalyticsService.logEvent(
          event: AnalyticsEventTypes.compassConversationClosed,
          parameters: <String, Object>{
            AnalyticsEventParameterKeys.turnIndex: chat.turnsCount,
          },
        ),
      ).called(1);

      verify(
        mockAnalyticsService.logEvent(
          event: AnalyticsEventTypes.compassMessage,
          parameters: <String, Object>{
            AnalyticsEventParameterKeys.turnIndex: 0,
          },
        ),
      ).called(1);
    });
  });

  group('resumeChat', () {
    test('emits CompassFabResumeChat presentation event', () async {
      expect(cubit.presentation, emits(isA<CompassFabResumeChat>()));

      cubit.resumeChat(chat);

      verify(
        mockAnalyticsService.logEvent(event: AnalyticsEventTypes.compassConversationContinued),
      ).called(1);
    });
  });
}
