import 'package:core/utils/staging_environment.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';

@module
abstract class FlutterLocalNotificationsInjectable {
  @lazySingleton
  @dev
  @staging
  @prod
  FlutterLocalNotificationsPlugin get flutterLocalNotifications => FlutterLocalNotificationsPlugin();
}
