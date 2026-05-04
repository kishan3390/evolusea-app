import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_compass/domain/model/chat_quota_wrapper.dart';
import 'package:d_compass/domain/model/chat_start_details.dart';
import 'package:d_compass/domain/model/chat_start_options.dart';
import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:d_compass/domain/model/intention.dart';

abstract class ChatService {
  Future<Either<HttpError, CompassChat>> startChat(Intention intention, ChatStartDetails details);
  Future<Either<HttpError, void>> endChat(String chatId);
  Future<Either<HttpError, CompassChat>> sendMessage({
    required String chatId,
    required String content,
  });
  Future<Either<HttpError, CompassChat>> getChat(String chatId);
  Future<Either<HttpError, CompassChat?>> getActiveChat();
  Future<Either<HttpError, ChatStartOptions>> getChatStartOptions(DateTime date);
  Future<Either<HttpError, ChatQuotaWrapper>> getChatQuota();
}
