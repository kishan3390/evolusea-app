import 'package:core/module/module_manifest.dart';
import 'package:injectable/injectable.dart';
import 'package:d_notes/dependency_injection/dependency_injection.module.dart';

class DNotesModule extends ModuleManifest {
  const DNotesModule();

  @override
  MicroPackageModule get dependencyInjectionModule => DNotesPackageModule();
}
