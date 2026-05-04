import 'package:core/module/module_manifest.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:d_compass/dependency_injection/dependency_injection.module.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';

class DCompassModule extends ModuleManifest {
  const DCompassModule();

  @override
  MicroPackageModule get dependencyInjectionModule => DCompassPackageModule();

  @override
  List<RouteGuard> get routeGuards => <RouteGuard>[
    // TODO: Put your route guards here
  ];

  @override
  List<NavigatorObserver> get routeObservers => <NavigatorObserver>[
    // TODO: Put your navigation observers here
  ];
}
