import 'package:d_user/data/model/compass_config_dto.dart';
import 'package:d_user/data/model/compass_config_request_dto.dart';
import 'package:d_user/data/model/profile_dto.dart';
import 'package:d_user/data/model/profile_request_dto.dart';
import 'package:d_user/data/user_api_routes.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'user_api_data_source.g.dart';

@injectable
@RestApi()
abstract class UserApiDataSource {
  @factoryMethod
  factory UserApiDataSource(Dio dio) = _UserApiDataSource;

  @GET(UserApiRoutes.profile)
  @NoBody()
  Future<ProfileDto> getProfile();

  @POST(UserApiRoutes.profile)
  Future<ProfileDto> createProfile(@Body() ProfileRequestDto request);

  @PUT(UserApiRoutes.profile)
  Future<ProfileDto> updateProfile(@Body() ProfileRequestDto request);

  @GET(UserApiRoutes.compassConfig)
  @NoBody()
  Future<CompassConfigDto> getCompassConfig();

  @POST(UserApiRoutes.compassConfig)
  Future<void> sendCompassConfig(@Body() CompassConfigRequestDto request);

  @PUT(UserApiRoutes.compassConfig)
  Future<void> updateCompassConfig(@Body() CompassConfigRequestDto request);
}
