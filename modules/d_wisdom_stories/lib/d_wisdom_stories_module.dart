import 'package:core/module/module_manifest.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';
import 'package:d_wisdom_stories/dependency_injection/dependency_injection.module.dart';

class DWisdomStoriesModule extends ModuleManifest {
  const DWisdomStoriesModule();

  @override
  MicroPackageModule get dependencyInjectionModule => DWisdomStoriesPackageModule();

  @override
  List<RouteGuard> get routeGuards => <RouteGuard>[
    // TODO: Put your route guards here
  ];

  @override
  List<NavigatorObserver> get routeObservers => <NavigatorObserver>[
    // TODO: Put your navigation observers here
  ];
}
