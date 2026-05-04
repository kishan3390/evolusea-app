import 'package:core/module/module_manifest.dart';
import 'package:f_debug_menu/dependency_injection/dependency_injection.module.dart';
import 'package:injectable/injectable.dart';

class FDebugMenuModule extends ModuleManifest {
  const FDebugMenuModule();

  @override
  MicroPackageModule get dependencyInjectionModule => FDebugMenuPackageModule();
}
