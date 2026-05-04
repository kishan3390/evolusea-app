import 'package:equatable/equatable.dart';

sealed class DebugMenuState extends Equatable {
  const DebugMenuState();

  @override
  List<Object?> get props => <Object>[];
}

final class DebugMenuIdleState extends DebugMenuState {
  const DebugMenuIdleState();
}

final class DebugMenuLoadedState extends DebugMenuState {
  final String? proxy;
  final Map<String, bool>? featureFlags;

  const DebugMenuLoadedState({
    this.proxy,
    this.featureFlags,
  });

  @override
  List<Object?> get props => <Object?>[
    proxy,
    featureFlags,
  ];
}
