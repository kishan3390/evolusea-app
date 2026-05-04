import 'package:core/module/module_manifest.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:f_quotes/dependency_injection/dependency_injection.module.dart';
import 'package:f_quotes/generated/l10n.dart';

class FQuotesModule extends ModuleManifest {
  const FQuotesModule();

  @override
  MicroPackageModule get dependencyInjectionModule => FQuotesPackageModule();

  @override
  LocalizationsDelegate<dynamic>? get localizationsDelegate => FQuotesStrings.delegate;
}
