import 'package:core/module/module_manifest.dart';
import 'package:d_firebase_notifications/dependency_injection/dependency_injection.module.dart';
import 'package:injectable/injectable.dart';

class DFirebaseNotificationsModule extends ModuleManifest {
  const DFirebaseNotificationsModule();

  @override
  MicroPackageModule get dependencyInjectionModule => DFirebaseNotificationsPackageModule();
}
