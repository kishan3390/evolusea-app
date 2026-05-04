import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors.dart';
import 'package:d_compass/domain/model/chat_quota_wrapper.dart';
import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:d_compass/domain/service/chat_service.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:f_compass/presentation/widgets/compass_fab/cubit/compass_fab_presentation_event.dart';
import 'package:f_compass/presentation/widgets/compass_fab/cubit/compass_fab_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class CompassFabCubit extends DorCubit<CompassFabState>
    with BlocPresentationMixin<CompassFabState, CompassFabPresentationEvent> {
  final ChatService _chatService;
  final AnalyticsService _analyticsService;

  CompassFabCubit(
    this._chatService,
    this._analyticsService,
  ) : super(const CompassFabIdle());

  Future<void> tryOpenChat() async {
    emit(const CompassFabLoading());

    final Either<HttpError, CompassChat?> result = await _chatService.getActiveChat();
    await result.fold(
      (HttpError error) {
        emit(const CompassFabIdle());
        emitPresentation(const CompassFabFailure());
      },
      (CompassChat? chat) async {
        if (chat != null) {
          emit(const CompassFabIdle());
          emitPresentation(CompassFabActiveChatFound(chat));
        } else {
          final Either<HttpError, ChatQuotaWrapper> result = await _chatService.getChatQuota();
          result.fold(
            (HttpError error) {
              emit(const CompassFabIdle());
              emitPresentation(const CompassFabFailure());
            },
            (ChatQuotaWrapper quota) {
              emit(const CompassFabIdle());
              if (quota.create.isAllowed) {
                _logCompassOpened();
                emitPresentation(const CompassFabActiveChatNotFound());
              } else {
                _logCompassQuotaBannerViewed();
                emitPresentation(const CompassFabChatQuotaReached());
              }
            },
          );
        }
      },
    );
  }

  Future<void> startNewChat(CompassChat activeChat) async {
    final Either<HttpError, void> result = await _chatService.endChat(activeChat.id);
    await result.fold(
      (HttpError error) {
        emitPresentation(const CompassFabFailure());
      },
      (void _) async {
        _logCompassChatClosed(activeChat);

        final Either<HttpError, ChatQuotaWrapper> quotaResult = await _chatService.getChatQuota();
        quotaResult.fold(
          (HttpError error) {
            emitPresentation(const CompassFabFailure());
          },
          (ChatQuotaWrapper quota) {
            if (quota.create.isAllowed) {
              _logCompassNewChatStarted();
              emitPresentation(const CompassFabStartNewChat());
            } else {
              _logCompassQuotaBannerViewed();
              emitPresentation(const CompassFabChatQuotaReached());
            }
          },
        );
      },
    );
  }

  void resumeChat(CompassChat chat) {
    _logCompassChatResumed();
    emitPresentation(CompassFabResumeChat(chat));
  }

  void _logCompassOpened() => _analyticsService.logEvent(
    event: AnalyticsEventTypes.compassOpened,
    parameters: <String, Object>{
      AnalyticsEventParameterKeys.type: AnalyticsEventParameterValues.homeButton,
    },
  );

  void _logCompassNewChatStarted() => _analyticsService.logEvent(
    event: AnalyticsEventTypes.compassMessage,
    parameters: <String, Object>{
      AnalyticsEventParameterKeys.turnIndex: 0,
    },
  );

  void _logCompassChatClosed(CompassChat chat) => _analyticsService.logEvent(
    event: AnalyticsEventTypes.compassConversationClosed,
    parameters: <String, Object>{
      AnalyticsEventParameterKeys.turnIndex: chat.turnsCount,
    },
  );

  void _logCompassQuotaBannerViewed() => _analyticsService.logEvent(
    event: AnalyticsEventTypes.subscriptionBannerViewed,
    parameters: <String, Object>{
      AnalyticsEventParameterKeys.featureName: AnalyticsEventParameterValues.compass,
    },
  );

  void _logCompassChatResumed() => _analyticsService.logEvent(event: AnalyticsEventTypes.compassConversationContinued);
}
