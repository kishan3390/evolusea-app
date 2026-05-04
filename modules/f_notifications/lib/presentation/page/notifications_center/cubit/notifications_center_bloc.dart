import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:d_in_app_notifications/domain/model/in_app_notification_data.dart';
import 'package:d_in_app_notifications/domain/service/in_app_notifications_service.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class NotificationsCenterBloc extends DorPaginatedPageBloc<InAppNotificationData> {
  final InAppNotificationsService _inAppNotificationsService;

  NotificationsCenterBloc(this._inAppNotificationsService);

  @override
  DorPaginatedListLoader<InAppNotificationData> get listLoader => _inAppNotificationsService;
}
