import 'package:core/module/module_manifest.dart';
import 'package:injectable/injectable.dart';
import 'package:d_vision_boards/dependency_injection/dependency_injection.module.dart';

class DVisionBoardsModule extends ModuleManifest {
  const DVisionBoardsModule();

  @override
  MicroPackageModule get dependencyInjectionModule => DVisionBoardsPackageModule();
}
