import 'dart:async';

import 'package:flutter/foundation.dart';

mixin AsyncInitializableMixin {
  final Completer<void> _initializationCompleter = Completer<void>();

  Future<void> get initialized => _initializationCompleter.future;

  bool get alreadyInitialized => _initializationCompleter.isCompleted;

  @mustCallSuper
  Future<void> init() async => _initializationCompleter.complete();
}

mixin AsyncInitializableMixinWithParam<T> {
  final Completer<void> _initializationCompleter = Completer<void>();

  Future<void> get initialized => _initializationCompleter.future;

  bool get alreadyInitialized => _initializationCompleter.isCompleted;

  @mustCallSuper
  Future<void> init(T _) async => _initializationCompleter.complete();
}
