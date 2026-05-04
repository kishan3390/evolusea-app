library d_quotes;

import 'package:core/module/module_manifest.dart';
import 'package:injectable/injectable.dart';
import 'package:d_quotes/dependency_injection/dependency_injection.module.dart';

export 'domain/model/daily_quote.dart';
export 'domain/service/quote_service.dart';

class DQuotesModule extends ModuleManifest {
  const DQuotesModule();

  @override
  MicroPackageModule get dependencyInjectionModule => DQuotesPackageModule();
}
