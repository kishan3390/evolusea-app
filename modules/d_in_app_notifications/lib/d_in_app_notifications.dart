import 'package:core/module/module_manifest.dart';
import 'package:d_in_app_notifications/dependency_injection/dependency_injection.module.dart';
import 'package:injectable/injectable.dart';

class DInAppNotificationsModule extends ModuleManifest {
  const DInAppNotificationsModule();

  @override
  MicroPackageModule get dependencyInjectionModule => DInAppNotificationsPackageModule();
}
