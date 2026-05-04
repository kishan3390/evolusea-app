import 'package:core/module/module_manifest.dart';
import 'package:injectable/injectable.dart';
import 'package:d_paths/dependency_injection/dependency_injection.module.dart';

class DPathsModule extends ModuleManifest {
  const DPathsModule();

  @override
  MicroPackageModule get dependencyInjectionModule => DPathsPackageModule();
}
