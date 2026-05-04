import 'package:equatable/equatable.dart';

sealed class PushNotificationsHandlerState extends Equatable {
  const PushNotificationsHandlerState();

  @override
  List<Object?> get props => <Object?>[];
}

class PushNotificationsHandlerStateInitial extends PushNotificationsHandlerState {
  const PushNotificationsHandlerStateInitial();
}

class PushNotificationsHandlerStateNavigateToHome extends PushNotificationsHandlerState {
  const PushNotificationsHandlerStateNavigateToHome();
}

class PushNotificationsHandlerStateNavigateToPath extends PushNotificationsHandlerState {
  final String path;

  const PushNotificationsHandlerStateNavigateToPath(this.path);

  @override
  List<Object?> get props => <Object?>[path];
}
