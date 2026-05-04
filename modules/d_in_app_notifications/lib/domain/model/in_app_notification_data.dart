import 'package:d_in_app_notifications/domain/model/in_app_notification_type.dart';
import 'package:equatable/equatable.dart';

class InAppNotificationData extends Equatable {
  final String id;
  final String title;
  final String? description;
  final DateTime createdAt;
  final InAppNotificationType type;

  const InAppNotificationData({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.type,
    this.description,
  });

  @override
  List<Object?> get props => <Object?>[
    id,
    title,
    type,
    createdAt,
    description,
  ];
}
