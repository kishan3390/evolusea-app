import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:d_compass/domain/model/compass_chat_message.dart';
import 'package:d_compass/domain/model/speaker.dart';
import 'package:design_system/generated/assets.gen.dart' as DesignSystemAssets;
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_rounded_container.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_compass/generated/l10n.dart';
import 'package:f_compass/presentation/model/intention_extensions.dart';
import 'package:f_compass/presentation/model/topic_extensions.dart';
import 'package:f_compass/presentation/page/chat/chat_theme_context_extensions.dart';
import 'package:f_compass/presentation/page/chat/cubit/chat_cubit.dart';
import 'package:f_compass/presentation/page/chat/cubit/chat_presentation_event.dart';
import 'package:f_compass/presentation/page/chat/cubit/chat_state.dart';
import 'package:f_compass/presentation/page/chat/hooks/use_chat_controller.dart';
import 'package:f_compass/presentation/widgets/chat_closed_bottom_bar.dart';
import 'package:f_compass/presentation/widgets/chat_composer.dart';
import 'package:f_compass/presentation/widgets/chat_configuration_header.dart';
import 'package:f_compass/presentation/widgets/compass_error_body.dart';
import 'package:f_compass/presentation/widgets/dor_chat_message.dart';
import 'package:f_compass/presentation/widgets/dor_chat_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:uuid/uuid.dart';

class ChatPage extends HookWidget {
  static const String _turnIndexMetadataKey = 'turnIndex';

  const ChatPage({
    required this.chatId,
    super.key,
  });

  final String chatId;

  @override
  Widget build(BuildContext context) {
    final ChatController chatController = useChatController();
    final ChatCubit chatCubit = useBloc<ChatCubit>();
    final ChatState chatState = useBlocBuilder(chatCubit);

    useOnce(() => chatCubit.init(chatId: chatId));

    useOnStreamChange(
      chatCubit.presentation,
      onData: (ChatPresentationEvent event) => _listener(event, chatController),
    );

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: context.colors.primary.shade50,
        appBar: DorTopAppBar(
          title: FCompassStrings.of(context).chat_page_title,
          trailingIcon: DorTopAppBarTrailingIcon(
            iconName: DesignSystemAssets.Assets.images.svg.icons.close,
            onTap: () => Navigator.of(context).popUntil((Route<dynamic> route) => route.isFirst),
            semanticsLabel: DesignSystemStrings.of(context).dor_top_app_bar_close_icon_label,
          ),
          isDark: true,
        ),
        body: switch (chatState) {
          ChatStateLoading() => const _LoadingContent(),
          ChatStateError() => _ErrorContent(onRetry: () => chatCubit.init(chatId: chatId)),
          ChatStateTypingEnabled(chat: final CompassChat chat) ||
          ChatStateTypingDisabled(chat: final CompassChat chat) ||
          ChatStateClosed(chat: final CompassChat chat) => ColoredBox(
            color: context.colors.neutral.shade80,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.spacing.sm,
                    vertical: context.spacing.xs,
                  ),
                  child: Column(
                    spacing: context.spacing.xs,
                    children: <Widget>[
                      ChatConfigurationHeader(
                        title: FCompassStrings.of(context).chat_intention_label,
                        value: chat.intention.toUiModel().title,
                        icon: chat.intention.toUiModel().smallIcon,
                      ),
                      ChatConfigurationHeader(
                        title: FCompassStrings.of(context).chat_topic_label,
                        value: chat.topic.toUiModel().title,
                        icon: chat.topic.toUiModel().smallIcon,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: DorRoundedContainer(
                    child: DorChatTheme(
                      child: Chat(
                        theme: context.chatTheme,
                        timeFormat: context.localDateTimeFormat,
                        builders: Builders(
                          composerBuilder: (BuildContext context) => chatState is ChatStateClosed
                              ? const SizedBox.shrink()
                              : ChatComposer(
                                  isSendButtonHidden: chatState is ChatStateTypingDisabled,
                                ),
                          textMessageBuilder:
                              (
                                BuildContext context,
                                TextMessage message,
                                int index, {
                                required bool isSentByMe,
                                MessageGroupStatus? groupStatus,
                              }) => DorChatMessage(
                                onDiscardTap: () {
                                  chatController.removeMessage(message);
                                  chatCubit.onMessageDiscarded();
                                },
                                onRetryTap: () {
                                  chatController.updateMessage(
                                    message,
                                    message.copyWith(status: MessageStatus.sending),
                                  );
                                  chatCubit.sendUserMessage(
                                    chatId: chat.id,
                                    message: message,
                                  );
                                },
                                isSentByMe: isSentByMe,
                                message: message,
                                index: index,
                              ),
                        ),
                        onMessageSend: (String text) {
                          final int lastTurnIndex =
                              chatController.messages.last.metadata![_turnIndexMetadataKey] as int;
                          final TextMessage userMessage = TextMessage(
                            metadata: <String, dynamic>{
                              _turnIndexMetadataKey: lastTurnIndex,
                            },
                            status: MessageStatus.sending,
                            id: const Uuid().v4(),
                            authorId: Speaker.user.name,
                            createdAt: DateTime.now(),
                            text: text.trim(),
                          );
                          chatController.insertMessage(userMessage);
                          chatCubit.sendUserMessage(
                            chatId: chat.id,
                            message: userMessage,
                          );
                        },
                        chatController: chatController,
                        currentUserId: Speaker.user.name,
                        resolveUser: (UserID id) async => User(id: id),
                      ),
                    ),
                  ),
                ),
                if (chatState is ChatStateClosed) const ChatClosedBottomBar(),
              ],
            ),
          ),
        },
      ),
    );
  }

  Future<void> _listener(ChatPresentationEvent event, ChatController chatController) async => switch (event) {
    ChatMessageSentSuccess() => await _onMessageSentSuccess(event, chatController),
    ChatMessageSentFailure() => await chatController.updateMessage(
      event.userMessage,
      event.userMessage.copyWith(
        status: MessageStatus.error,
      ),
    ),
    ChatInitialized() => await chatController.setMessages(
      event.chat.messages
          .map(
            (CompassChatMessage message) => TextMessage(
              metadata: <String, dynamic>{
                _turnIndexMetadataKey: message.turnIndex,
              },
              id: message.id,
              authorId: message.speaker.name,
              createdAt: message.createdAt,
              text: message.content,
            ),
          )
          .toList(),
    ),
  };

  Future<void> _onMessageSentSuccess(ChatMessageSentSuccess event, ChatController chatController) async {
    final CompassChatMessage systemResponse = event.systemResponse;
    await chatController.updateMessage(
      event.userMessage,
      event.userMessage.copyWith(
        status: MessageStatus.sent,
      ),
    );
    await chatController.insertMessage(
      TextMessage(
        metadata: <String, dynamic>{
          _turnIndexMetadataKey: systemResponse.turnIndex,
        },
        id: systemResponse.id,
        authorId: systemResponse.speaker.name,
        createdAt: systemResponse.createdAt,
        text: systemResponse.content,
      ),
    );
  }
}

class _ErrorContent extends StatelessWidget {
  final VoidCallback onRetry;

  const _ErrorContent({
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) => DorRoundedContainer(
    child: CompassErrorBody(onRetry: onRetry),
  );
}

class _LoadingContent extends StatelessWidget {
  const _LoadingContent();

  @override
  Widget build(BuildContext context) => const DorRoundedContainer(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Center(child: DorLoader()),
      ],
    ),
  );
}
