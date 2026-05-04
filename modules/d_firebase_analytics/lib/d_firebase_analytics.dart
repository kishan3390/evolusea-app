import 'package:core/module/module_manifest.dart';
import 'package:d_firebase_analytics/dependency_injection/dependency_injection.module.dart';
import 'package:d_firebase_analytics/routing/observers/router_analytics_observer.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

class DFirebaseAnalyticsModule extends ModuleManifest {
  const DFirebaseAnalyticsModule();

  @override
  MicroPackageModule get dependencyInjectionModule => DFirebaseAnalyticsPackageModule();

  @override
  List<NavigatorObserver> get routeObservers => <NavigatorObserver>[
    RouterAnalyticsObserver(),
  ];
}
