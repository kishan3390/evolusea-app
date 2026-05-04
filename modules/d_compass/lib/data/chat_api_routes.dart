class ChatApiRoutes {
  static const String startChat = '/users/me/compass/chats/start';
  static const String closeChat = '/users/me/compass/chats/close';
  static const String sendMessage = '/users/me/compass/chats/{compassChatId}/messages/send';
  static const String getChats = '/users/me/compass/chats';
  static const String getChatById = '/users/me/compass/chats/{compassChatId}';
  static const String getChatStartOptions = '/users/me/compass/chats/start/options';
  static const String getChatQuota = '/users/me/compass/chats/quota';
}
