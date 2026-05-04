import 'package:app/dependency_injection/dependency_injection.module.dart';
import 'package:app/generated/l10n.dart';
import 'package:core/module/module_manifest.dart';
// ignore: implementation_imports
import 'package:flutter/src/widgets/localizations.dart';
// ignore: implementation_imports
import 'package:injectable/src/micro_package_module.dart';

class AppModule extends ModuleManifest {
  const AppModule();

  @override
  MicroPackageModule get dependencyInjectionModule => AppPackageModule();

  @override
  LocalizationsDelegate<dynamic> get localizationsDelegate => AppStrings.delegate;
}
