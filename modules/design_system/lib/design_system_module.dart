import 'package:core/module/module_manifest.dart';
import 'package:design_system/dependency_injection/dependency_injection.module.dart';
import 'package:design_system/generated/l10n.dart';
// ignore: implementation_imports
import 'package:flutter/src/widgets/localizations.dart';
import 'package:injectable/injectable.dart';

class DesignSystemModule extends ModuleManifest {
  const DesignSystemModule();

  @override
  MicroPackageModule get dependencyInjectionModule => DesignSystemPackageModule();

  @override
  LocalizationsDelegate<dynamic> get localizationsDelegate => DesignSystemStrings.delegate;
}
