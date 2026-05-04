import 'package:core/module/module_manifest.dart';
import 'package:d_user/dependency_injection/dependency_injection.module.dart';
import 'package:injectable/injectable.dart';

class DUserModule extends ModuleManifest {
  const DUserModule();

  @override
  MicroPackageModule get dependencyInjectionModule => DUserPackageModule();
}
