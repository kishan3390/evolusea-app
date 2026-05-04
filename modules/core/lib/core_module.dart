import 'package:core/dependency_injection/dependency_injection.module.dart';
import 'package:core/generated/l10n.dart';
import 'package:core/module/module_manifest.dart';
import 'package:core/routing/guards/generic_error_handler_guard.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:core/routing/observers/debug_observer.dart';
import 'package:core/routing/observers/disable_splash_observer.dart';
// ignore: implementation_imports
import 'package:flutter/src/widgets/localizations.dart';
// ignore: implementation_imports
import 'package:flutter/src/widgets/navigator.dart';
import 'package:injectable/injectable.dart';

class CoreModule extends ModuleManifest {
  const CoreModule();

  @override
  MicroPackageModule get dependencyInjectionModule => CorePackageModule();

  @override
  List<RouteGuard> get routeGuards => <RouteGuard>[
    GenericErrorHandlerGuard(),
  ];

  @override
  List<NavigatorObserver> get routeObservers => <NavigatorObserver>[
    DebugObserver(),
    DisableSplashObserver(),
  ];

  @override
  LocalizationsDelegate<dynamic> get localizationsDelegate => CoreStrings.delegate;
}
