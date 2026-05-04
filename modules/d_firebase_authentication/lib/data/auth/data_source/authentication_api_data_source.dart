import 'package:d_firebase_authentication/data/auth_api_routes.dart';
import 'package:d_firebase_authentication/data/models/account_dto.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'authentication_api_data_source.g.dart';

@injectable
@RestApi()
abstract class AuthenticationApiDataSource {
  @factoryMethod
  factory AuthenticationApiDataSource(Dio dio) = _AuthenticationApiDataSource;

  @POST(AuthApiRoutes.accountSync)
  @NoBody()
  Future<AccountDto> accountSync();

  @DELETE(AuthApiRoutes.account)
  @NoBody()
  Future<void> deleteAccount();
}
