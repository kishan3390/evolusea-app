import 'dart:io';

import 'package:app/app_modules_config.dart';
import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:d_firebase_notifications/data/data_source/push_notifications_dispatcher.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';

/// The background message handler has to be a top-level function, as it might be triggered when the app is terminated.
@pragma('vm:entry-point')
Future<void> handleBackgroundMessage(RemoteMessage message) async {
  try {
    Fimber.plantTree(DebugTree());
    Fimber.i('FCM Background Message: ${message.toMap()}');
    final [String languageCode, String countryCode] = Platform.localeName.split('_');
    final Locale locale = Locale(languageCode, countryCode);
    final AppModulesConfig modulesConfig = AppModulesConfig();
    for (final LocalizationsDelegate<dynamic> delegate in modulesConfig.localizationsDelegates) {
      await delegate.load(locale);
    }
    await Firebase.initializeApp();
    await getIt.reset();
    await modulesConfig.initModules();
    await getIt.allReady();
    final PushNotificationsDispatcher dispatcher = getIt<PushNotificationsDispatcher>();
    if (message.notification == null) {
      dispatcher.dispatchSilentNotification(message);
    }
  } catch (e, s) {
    Fimber.e('Error while handling background message', ex: e, stacktrace: s);
    await getIt<FirebaseCrashlytics>().recordError(e, s);
  }
}
