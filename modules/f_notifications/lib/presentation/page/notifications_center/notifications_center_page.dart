import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:d_in_app_notifications/domain/model/in_app_notification_data.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_subpage_scaffold.dart';
import 'package:design_system/presentation/widgets/pagination/dor_paginated_page.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_notifications/generated/assets.gen.dart';
import 'package:f_notifications/generated/l10n.dart';
import 'package:f_notifications/presentation/page/notifications_center/cubit/notifications_center_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NotificationsCenterPage extends HookWidget {
  const NotificationsCenterPage({super.key});

  @override
  Widget build(BuildContext context) => DorSubpageScaffold(
    title: FNotificationsStrings.of(context).notifications_page_title,
    scrollable: false,
    content: DorPaginatedPage<NotificationsCenterBloc, InAppNotificationData>(
      blocFactory: getIt<NotificationsCenterBloc>,
      itemBuilder: (BuildContext context, List<InAppNotificationData> notifications, int index) {
        final InAppNotificationData notification = notifications[index];
        return _NotificationTile(notification: notification);
      },
      emptyBuilder: (BuildContext context) =>
          Text(FNotificationsStrings.of(context).notifications_page_empty_notifications),
      fullPageLoadingBuilder: (BuildContext context) => const DorLoader(),
      listItemLoadingBuilder: (BuildContext context) => const DorLoader(),
    ),
  );
}

class _NotificationTile extends StatelessWidget {
  final InAppNotificationData notification;

  const _NotificationTile({
    required this.notification,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(vertical: context.spacing.m),
    child: Row(
      children: <Widget>[
        SvgPicture.asset(
          Assets.images.svg.icons.placeholder,
          colorFilter: ColorFilter.mode(context.colors.neutral.shade0, BlendMode.srcIn),
        ),
        SizedBox(width: context.spacing.m),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Semantics(
                label: notification.title,
                header: true,
                child: Text(
                  notification.title,
                  style: context.typography.bodyMedium.colored(context.colors.neutral.shade0),
                ),
              ),
              SizedBox(height: context.spacing.xs),
              if (notification.description != null)
                Text(
                  notification.description!,
                  style: context.typography.bodySmall.colored(context.colors.neutral.shade0),
                ),
              Text(
                notification.createdAt.toFormattedStringWithTime(context),
                style: context.typography.bodySmall.colored(context.colors.neutral.shade0),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
