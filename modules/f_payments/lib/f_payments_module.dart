import 'package:core/module/module_manifest.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:f_payments/dependency_injection/dependency_injection.module.dart';
import 'package:f_payments/generated/l10n.dart';

class FPaymentsModule extends ModuleManifest {
  const FPaymentsModule();

  @override
  MicroPackageModule get dependencyInjectionModule => FPaymentsPackageModule();

  @override
  LocalizationsDelegate<dynamic>? get localizationsDelegate => FPaymentsStrings.delegate;
}
