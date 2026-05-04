import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:d_in_app_notifications/domain/model/in_app_notification_data.dart';

abstract class InAppNotificationsService implements DorPaginatedListLoader<InAppNotificationData> {
  Future<List<InAppNotificationData>> getNotifications({
    required int page,
    required int pageSize,
  });
}
