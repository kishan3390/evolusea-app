import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/extension/dio_error_extension.dart';
import 'package:d_compass/data/data_source/chat_api_data_source.dart';
import 'package:d_compass/data/model/chat_dto.dart';
import 'package:d_compass/data/model/chat_quota_wrapper_dto.dart';
import 'package:d_compass/data/model/chat_response_dto.dart';
import 'package:d_compass/data/model/chat_start_options_dto.dart';
import 'package:d_compass/data/model/chats_list_response_dto.dart';
import 'package:d_compass/data/model/close_chat_request_dto.dart';
import 'package:d_compass/domain/model/chat_quota_wrapper.dart';
import 'package:d_compass/domain/model/chat_start_details.dart';
import 'package:d_compass/domain/model/chat_start_options.dart';
import 'package:d_compass/domain/model/chat_status.dart';
import 'package:d_compass/domain/model/compass_chat.dart';
import 'package:d_compass/domain/model/intention.dart';
import 'package:d_compass/domain/service/chat_service.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ChatService)
class ChatServiceImpl implements ChatService {
  final ChatApiDataSource _apiDataSource;

  ChatServiceImpl(this._apiDataSource);

  @override
  Future<Either<HttpError, CompassChat>> startChat(Intention intention, ChatStartDetails details) async {
    try {
      final ChatResponseDto response = await _apiDataSource.startChat(
        ChatStartRequestDto.fromDomain(intention, details),
      );
      final CompassChat chat = response.toDomain();
      if (chat.messages.isEmpty) {
        return const Failure<HttpError, CompassChat>(
          UnknownHttpError(statusCode: null, message: 'Server returned chat with no messages'),
        );
      }
      return Success<HttpError, CompassChat>(chat);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error starting chat');
      return Failure<HttpError, CompassChat>(e.handleException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.toString());
      return Failure<HttpError, CompassChat>(UnknownHttpError(statusCode: null, message: e.toString()));
    }
  }

  @override
  Future<Either<HttpError, void>> endChat(String chatId) async {
    try {
      await _apiDataSource.closeChat(CloseChatRequestDto(chatId));
      return const Success<HttpError, void>(null);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error closing chat');
      return Failure<HttpError, void>(e.handleException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.toString());
      return Failure<HttpError, void>(UnknownHttpError(statusCode: null, message: e.toString()));
    }
  }

  @override
  Future<Either<HttpError, CompassChat>> sendMessage({required String chatId, required String content}) async {
    try {
      final ChatResponseDto response = await _apiDataSource.sendMessage(
        chatId,
        ChatSendMessageRequestDto.fromContent(content),
      );
      final CompassChat chat = response.toDomain();
      if (chat.messages.isEmpty) {
        return const Failure<HttpError, CompassChat>(
          UnknownHttpError(statusCode: null, message: 'Server returned empty message list after sending message'),
        );
      }
      return Success<HttpError, CompassChat>(chat);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error sending message');
      return Failure<HttpError, CompassChat>(e.handleException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.toString());
      return Failure<HttpError, CompassChat>(UnknownHttpError(statusCode: null, message: e.toString()));
    }
  }

  @override
  Future<Either<HttpError, CompassChat?>> getActiveChat() async {
    try {
      // There should be only one active chat at a time, so we just get the first one if it exists
      final ChatsListResponseDto response = await _apiDataSource.getChats(1, 1, ChatStatus.active.value);
      if (response.items.isNotEmpty) {
        final CompassChat chat = response.items.first.toDomain();
        return Success<HttpError, CompassChat?>(chat);
      }
      return const Success<HttpError, CompassChat?>(null);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error getting active chat');
      return Failure<HttpError, CompassChat>(e.handleException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.toString());
      return Failure<HttpError, CompassChat>(UnknownHttpError(statusCode: null, message: e.toString()));
    }
  }

  @override
  Future<Either<HttpError, CompassChat>> getChat(String chatId) async {
    try {
      final ChatResponseDto response = await _apiDataSource.getChatById(chatId, true);
      final CompassChat chat = response.toDomain();
      return Success<HttpError, CompassChat>(chat);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error getting chat');
      return Failure<HttpError, CompassChat>(e.handleException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.toString());
      return Failure<HttpError, CompassChat>(UnknownHttpError(statusCode: null, message: e.toString()));
    }
  }

  @override
  Future<Either<HttpError, ChatStartOptions>> getChatStartOptions(DateTime date) async {
    try {
      final ChatStartOptionsDto response = await _apiDataSource.getChatStartOptions(date.toIso8601String());
      final ChatStartOptions options = response.toDomain();
      return Success<HttpError, ChatStartOptions>(options);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error getting chat start options');
      return Failure<HttpError, ChatStartOptions>(e.handleException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.toString());
      return Failure<HttpError, ChatStartOptions>(UnknownHttpError(statusCode: null, message: e.toString()));
    }
  }

  @override
  Future<Either<HttpError, ChatQuotaWrapper>> getChatQuota() async {
    try {
      final ChatQuotaWrapperDto response = await _apiDataSource.getChatQuota();
      final ChatQuotaWrapper quota = response.toDomain();
      return Success<HttpError, ChatQuotaWrapper>(quota);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.message ?? 'Error getting chat quota');
      return Failure<HttpError, ChatQuotaWrapper>(e.handleException);
    } catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, message: e.toString());
      return Failure<HttpError, ChatQuotaWrapper>(UnknownHttpError(statusCode: null, message: e.toString()));
    }
  }
}
