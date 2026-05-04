part of 'push_notification_interaction_result.dart';

class NavigationPushNotification with EquatableMixin implements PushNotificationInteractionResult {
  final String path;

  const NavigationPushNotification(this.path);

  @override
  List<Object> get props => <Object>[path];
}
