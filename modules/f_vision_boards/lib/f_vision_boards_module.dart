import 'package:core/module/module_manifest.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:f_vision_boards/dependency_injection/dependency_injection.module.dart';
import 'package:f_vision_boards/generated/l10n.dart';

class FVisionBoardsModule extends ModuleManifest {
  const FVisionBoardsModule();

  @override
  MicroPackageModule get dependencyInjectionModule => FVisionBoardsPackageModule();

  @override
  LocalizationsDelegate<dynamic>? get localizationsDelegate => FVisionBoardsStrings.delegate;
}
