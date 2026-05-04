import 'package:core/module/module_manifest.dart';
import 'package:injectable/injectable.dart';
import 'package:d_payments/dependency_injection/dependency_injection.module.dart';

class DPaymentsModule extends ModuleManifest {
  const DPaymentsModule();

  @override
  MicroPackageModule get dependencyInjectionModule => DPaymentsPackageModule();

}
