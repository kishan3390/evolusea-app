import 'package:core/utils/staging_environment.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';

@module
abstract class FirebaseMessagingModule {
  @dev
  @staging
  @prod
  FirebaseMessaging get firebaseMessaging => FirebaseMessaging.instance;
}
