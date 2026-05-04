import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';

ChatController useChatController() {
  final InMemoryChatController controller = useMemoized(() => InMemoryChatController());

  useEffect(() => controller.dispose, <Object?>[controller]);

  return controller;
}

