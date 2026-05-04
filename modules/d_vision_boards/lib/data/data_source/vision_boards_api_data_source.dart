import 'package:d_vision_boards/data/models/create_vision_board_request_dto.dart';
import 'package:d_vision_boards/data/models/vision_board_details_dto.dart';
import 'package:d_vision_boards/data/models/vision_board_quota_wrapper_dto.dart';
import 'package:d_vision_boards/data/models/vision_board_simple_dto.dart';
import 'package:d_vision_boards/data/models/vision_board_simple_paginated_list_dto.dart';
import 'package:d_vision_boards/data/vision_boards_api_routes.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'vision_boards_api_data_source.g.dart';

@injectable
@RestApi()
abstract class VisionBoardsApiDataSource {
  @factoryMethod
  factory VisionBoardsApiDataSource(Dio dio) = _VisionBoardsApiDataSource;

  @GET(VisionBoardsApiRoutes.visionBoards)
  Future<VisionBoardSimplePaginatedListDto> getVisionBoards(
    @Query('page') int page,
    @Query('perPage') int perPage,
  );

  @GET(VisionBoardsApiRoutes.getVisionBoardQuota)
  Future<VisionBoardQuotaWrapperDto> getVisionBoardQuota();

  @POST(VisionBoardsApiRoutes.createVisionBoard)
  Future<VisionBoardSimpleDto> createVisionBoard(@Body() CreateVisionBoardRequestDto request);

  @GET(VisionBoardsApiRoutes.visionBoardDetails)
  Future<VisionBoardDetailsDto> getVisionBoardDetails(@Path('visionBoardId') String visionBoardId);

  @PUT(VisionBoardsApiRoutes.visionBoardDetails)
  Future<VisionBoardSimpleDto> updateVisionBoard(
    @Path('visionBoardId') String visionBoardId,
    @Body() CreateVisionBoardRequestDto request,
  );

  @DELETE(VisionBoardsApiRoutes.visionBoardDetails)
  Future<void> deleteVisionBoard(@Path('visionBoardId') String visionBoardId);
}
