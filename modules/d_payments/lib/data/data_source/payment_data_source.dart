import 'package:d_payments/data/payment_api_routes.dart';
import 'package:d_payments/data/models/entitlements_response_dto.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'payment_data_source.g.dart';

@injectable
@RestApi()
abstract class PaymentDataSource {
  @factoryMethod
  factory PaymentDataSource(Dio dio) = _PaymentDataSource;

  @POST(PaymentApiRoutes.entitlementsSync)
  Future<EntitlementsResponseDto> syncEntitlements();
}
