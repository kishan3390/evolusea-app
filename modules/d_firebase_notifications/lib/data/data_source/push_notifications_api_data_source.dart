import 'package:d_firebase_notifications/data/model/notification_token_request_dto.dart';
import 'package:d_firebase_notifications/data/notifications_api_routes.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'push_notifications_api_data_source.g.dart';

@injectable
@RestApi()
abstract class PushNotificationsApiDataSource {
  @factoryMethod
  factory PushNotificationsApiDataSource(Dio dio) = _PushNotificationsApiDataSource;

  @POST(NotificationsApiRoutes.registerPushToken)
  Future<void> registerNotificationToken(@Body() NotificationTokenRequestDto request);

  @POST(NotificationsApiRoutes.unregisterPushToken)
  Future<void> unregisterNotificationToken(@Body() NotificationTokenRequestDto request);
}