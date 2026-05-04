import 'package:core/utils/navigation_callback.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/path_list_tile.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_vision_boards/generated/l10n.dart';
import 'package:f_vision_boards/presentation/widgets/vision_board_item_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PathsSectionDetails extends StatelessWidget {
  const PathsSectionDetails({
    required this.paths,
    required this.onPathTap,
  });

  final List<UserPath> paths;
  final NavigationCallbackWithParams<String> onPathTap;

  @override
  Widget build(BuildContext context) => VisionBoardItemSection(
    padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
    title: FVisionBoardsStrings.of(context).boards_details_page_paths_section_title,
    hideButton: true,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
      child: Column(
        children: paths
            .map(
              (UserPath path) => _PathListItem(
                path: path,
                onTap: () => onPathTap(context, path.id),
              ),
            )
            .toList(),
      ),
    ),
  );
}

class _PathListItem extends StatelessWidget {
  const _PathListItem({
    required this.path,
    required this.onTap,
  });

  final UserPath path;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: context.spacing.xs),
    child: PathListTile(
      title: path.title,
      onTap: onTap,
      status: path.status,
      enabled: true,
      trailing: SvgPicture.asset(
        Assets.images.svg.icons.navigateNext,
        height: context.spacing.sm,
        width: context.spacing.sm,
        fit: BoxFit.contain,
        colorFilter: ColorFilter.mode(
          context.colors.primary,
          BlendMode.srcIn,
        ),
      ),
    ),
  );
}
