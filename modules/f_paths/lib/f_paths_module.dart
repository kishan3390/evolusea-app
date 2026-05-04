import 'package:core/module/module_manifest.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:f_paths/dependency_injection/dependency_injection.module.dart';
import 'package:f_paths/generated/l10n.dart';

class FPathsModule extends ModuleManifest {
  const FPathsModule();

  @override
  MicroPackageModule get dependencyInjectionModule => FPathsPackageModule();

  @override
  LocalizationsDelegate<dynamic>? get localizationsDelegate => FPathsStrings.delegate;
}
