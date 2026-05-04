import 'package:design_system/generated/assets.gen.dart';
import 'package:core/domain/enums/path_status.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

extension PathStatusExtension on PathStatus {
  String get icon => switch (this) {
    PathStatus.awaiting => Assets.images.svg.icons.pathAwaiting,
    PathStatus.completed => Assets.images.svg.icons.pathCompleted,
    PathStatus.overdue => Assets.images.svg.icons.pathError,
  };

  Color iconColor(BuildContext context) => switch (this) {
    PathStatus.awaiting => context.colors.secondary.shade50,
    PathStatus.completed => context.colors.success.shade70,
    PathStatus.overdue => context.colors.error.shade70,
  };

  Color backgroundColor(BuildContext context) => switch (this) {
    PathStatus.awaiting => context.colors.secondary.shade90,
    PathStatus.completed => context.colors.success.shade99,
    PathStatus.overdue => context.colors.error.shade95,
  };

  String get chipIcon => switch (this) {
    PathStatus.awaiting => Assets.images.svg.icons.hourglassTop,
    PathStatus.completed => Assets.images.svg.icons.checkCircle,
    PathStatus.overdue => Assets.images.svg.icons.error,
  };

  String get chipTitle => switch (this) {
    PathStatus.awaiting => DesignSystemStrings.current.path_details_page_awaiting_path_status_label,
    PathStatus.completed => DesignSystemStrings.current.path_details_page_completed_path_status_label,
    PathStatus.overdue => DesignSystemStrings.current.path_details_page_overdue_path_status_label,
  };

  Color chipContentColor(BuildContext context) => switch (this) {
    PathStatus.awaiting => context.colors.neutral.shade40,
    PathStatus.completed => context.colors.success.shade50,
    PathStatus.overdue => context.colors.error.shade70,
  };

  Color? chipIconColor(BuildContext context) => switch (this) {
    PathStatus.awaiting => context.colors.neutral.shade40,
    PathStatus.completed => null,
    PathStatus.overdue => context.colors.error.shade70,
  };

  Color chipBackgroundColor(BuildContext context) => switch (this) {
    PathStatus.awaiting => context.colors.secondary.shade100,
    PathStatus.completed => context.colors.success.shade99,
    PathStatus.overdue => context.colors.error.shade99,
  };

  String get label => switch (this) {
    PathStatus.awaiting => DesignSystemStrings.current.path_details_page_awaiting_path_status_label,
    PathStatus.completed => DesignSystemStrings.current.path_details_page_completed_path_status_label,
    PathStatus.overdue => DesignSystemStrings.current.path_details_page_overdue_path_status_label,
  };
}
