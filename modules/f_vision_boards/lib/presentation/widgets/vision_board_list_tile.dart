import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:d_vision_boards/domain/models/vision_board_simple.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_chip.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_vision_boards/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class VisionBoardListTile extends StatelessWidget {
  const VisionBoardListTile({
    required this.visionBoard,
    required this.onTap,
  });

  final VisionBoardSimple visionBoard;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Stack(
    children: <Widget>[
      DecoratedBox(
        decoration: BoxDecoration(
          color: context.colors.secondary.shade80,
          borderRadius: BorderRadius.circular(context.designSystem.radiusM),
          border: Border.all(
            color: context.colors.secondary.shade40,
            width: 0.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.all(context.spacing.s),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  DorIconChip(
                    title: FVisionBoardsStrings.of(context).boards_page_list_item_items_count(
                      visionBoard.notesIds.length + visionBoard.pathsIds.length + visionBoard.wisdomStoriesIds.length,
                    ),
                    backgroundColor: context.colors.tertiary.shade80,
                    textColor: context.colors.tertiary.shade20,
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      top: context.spacing.m,
                      left: context.spacing.sm,
                      right: context.spacing.sm,
                      bottom: context.spacing.xl,
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        visionBoard.title,
                        style: context.typography.titleMedium.colored(context.colors.neutral.shade0),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                color: context.colors.neutral.shade99,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(context.designSystem.radiusM),
                  bottomRight: Radius.circular(context.designSystem.radiusM),
                ),
                border: Border.all(
                  color: context.colors.secondary.shade40,
                  width: 0.5,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  top: context.spacing.s,
                  bottom: context.spacing.s,
                  left: context.spacing.s,
                  right: context.spacing.xs,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    SvgPicture.asset(
                      Assets.images.svg.icons.calendar,
                      excludeFromSemantics: true,
                      colorFilter: ColorFilter.mode(context.colors.primary, BlendMode.srcIn),
                    ),
                    SizedBox(width: context.spacing.xs),
                    Expanded(
                      child: Text(
                        visionBoard.createdAt.toLocal().toFormattedString(context),
                        style: context.typography.bodySmall.colored(context.colors.neutral.shade20),
                      ),
                    ),
                    SizedBox(width: context.spacing.xs),
                    SvgPicture.asset(
                      Assets.images.svg.icons.navigateNext,
                      excludeFromSemantics: true,
                      colorFilter: ColorFilter.mode(context.colors.primary.shade20, BlendMode.srcIn),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      Positioned.fill(
        child: Material(
          borderRadius: BorderRadius.circular(context.designSystem.radiusM),
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(context.designSystem.radiusM),
            onTap: onTap,
          ),
        ),
      ),
    ],
  );
}
