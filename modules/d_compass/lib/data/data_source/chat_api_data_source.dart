import 'package:d_compass/data/model/chat_quota_wrapper_dto.dart';
import 'package:d_compass/data/model/chat_start_options_dto.dart';
import 'package:d_compass/data/model/chats_list_response_dto.dart';
import 'package:d_compass/data/model/close_chat_request_dto.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:d_compass/data/chat_api_routes.dart';
import 'package:d_compass/data/model/chat_dto.dart';
import 'package:d_compass/data/model/chat_response_dto.dart';

part 'chat_api_data_source.g.dart';

@injectable
@RestApi()
abstract class ChatApiDataSource {
  @factoryMethod
  factory ChatApiDataSource(Dio dio) = _ChatApiDataSource;

  @POST(ChatApiRoutes.startChat)
  Future<ChatResponseDto> startChat(@Body() ChatStartRequestDto request);

  @POST(ChatApiRoutes.closeChat)
  Future<void> closeChat(@Body() CloseChatRequestDto request);

  @POST(ChatApiRoutes.sendMessage)
  Future<ChatResponseDto> sendMessage(
    @Path('compassChatId') String chatId,
    @Body() ChatSendMessageRequestDto request,
  );

  @GET(ChatApiRoutes.getChatById)
  Future<ChatResponseDto> getChatById(
    @Path('compassChatId') String chatId,
    @Query('includeMessages') bool includeMessages,
  );

  @GET(ChatApiRoutes.getChats)
  Future<ChatsListResponseDto> getChats(
    @Query('page') int page,
    @Query('perPage') int perPage,
    @Query('status') String? status,
  );

  @GET(ChatApiRoutes.getChatStartOptions)
  Future<ChatStartOptionsDto> getChatStartOptions(@Query('date') String date);

  @GET(ChatApiRoutes.getChatQuota)
  Future<ChatQuotaWrapperDto> getChatQuota();
}
