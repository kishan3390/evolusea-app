import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

class DisableSplashObserver extends NavigatorObserver {
  static final Completer<void> _completer = Completer<void>();
  static Future<void> get splashScreenDisabledFuture => _completer.future;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (previousRoute == null) {
      FlutterNativeSplash.remove();
      if (!_completer.isCompleted) {
        _completer.complete();
      }
    }
  }
}
