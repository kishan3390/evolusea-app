import 'package:core/domain/pagination/model/dor_paginated_list_page.dart';
import 'package:d_in_app_notifications/data/data_source/firestore_in_app_notifications_data_source.dart';
import 'package:d_in_app_notifications/data/model/in_app_notification_data_dto.dart';
import 'package:d_in_app_notifications/domain/model/in_app_notification_data.dart';
import 'package:d_in_app_notifications/domain/service/in_app_notifications_service.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: InAppNotificationsService)
class InAppNotificationsServiceImpl implements InAppNotificationsService {
  final FirestoreInAppNotificationsDataSource _firestoreInAppNotificationsDataSource;

  const InAppNotificationsServiceImpl(this._firestoreInAppNotificationsDataSource);

  @override
  Future<List<InAppNotificationData>> getNotifications({
    required int page,
    required int pageSize,
  }) async {
    final List<InAppNotificationDataDto> notificationsDto = await _firestoreInAppNotificationsDataSource
        .getNotifications(
          page: page,
          pageSize: pageSize,
        );
    return notificationsDto.map((InAppNotificationDataDto e) => e.toDomain()).toList(growable: false);
  }

  @override
  String get initialPageId => 0.toString();

  @override
  Future<DorPaginatedListPage<InAppNotificationData>> loadNextPage(String pageId) async {
    final int index = int.parse(pageId);
    final List<InAppNotificationData> notifications = await getNotifications(page: index, pageSize: 10);
    return DorPaginatedListPage<InAppNotificationData>(
      pageId: index.toString(),
      items: notifications,
      nextPageId: notifications.isNotEmpty ? (index + 1).toString() : null,
    );
  }
}
