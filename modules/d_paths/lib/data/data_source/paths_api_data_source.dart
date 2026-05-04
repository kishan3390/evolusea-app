import 'package:d_paths/data/models/create_path_request_dto.dart';
import 'package:d_paths/data/models/path_quota_wrapper_dto.dart';
import 'package:d_paths/data/models/paths_paginated_list_dto.dart';
import 'package:d_paths/data/models/user_path_dto.dart';
import 'package:d_paths/data/paths_api_routes.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'paths_api_data_source.g.dart';

@injectable
@RestApi()
abstract class PathsApiDataSource {
  @factoryMethod
  factory PathsApiDataSource(Dio dio) = _PathsApiDataSource;

  @POST(PathsApiRoutes.paths)
  Future<UserPathDto> createPath(@Body() CreatePathRequestDto request);

  @PUT(PathsApiRoutes.path)
  Future<UserPathDto> updatePath(@Body() CreatePathRequestDto request, @Path('pathId') String pathId);

  @GET(PathsApiRoutes.path)
  Future<UserPathDto> getPath(@Path('pathId') String pathId);

  @DELETE(PathsApiRoutes.path)
  Future<void> deletePath(@Path('pathId') String pathId);

  @GET(PathsApiRoutes.paths)
  Future<PathsPaginatedListDto> getPaths(
    @Query('page') int page,
    @Query('perPage') int perPage,
    @Query('dateFrom') DateTime? dateFrom,
    @Query('dateTo') DateTime? dateTo,
    @Query('createdFrom') DateTime? createdFrom,
    @Query('createdTo') DateTime? createdTo,
  );

  @POST(PathsApiRoutes.completePath)
  Future<UserPathDto> completePath(@Path('pathId') String pathId);

  @POST(PathsApiRoutes.restorePath)
  Future<UserPathDto> restorePath(@Path('pathId') String pathId);

  @GET(PathsApiRoutes.getPathQuota)
  Future<PathQuotaWrapperDto> getPathQuota();
}
