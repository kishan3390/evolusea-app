import 'package:collection/collection.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:design_system/presentation/widgets/components/path_list_tile.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/generated/assets.gen.dart' as design_system_assets;
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_home/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomePathsSection extends StatelessWidget {
  const HomePathsSection({
    required List<UserPath> paths,
    required void Function(String) onPathPressed,
    required Future<void> Function(String) onCompletePressed,
    required Future<void> Function(String) onRestorePressed,
    required VoidCallback onAddPath,
    super.key,
  }) : _paths = paths,
       _onPathPressed = onPathPressed,
       _onCompletePressed = onCompletePressed,
       _onRestorePressed = onRestorePressed,
       _onAddPath = onAddPath;

  final List<UserPath> _paths;
  final void Function(String) _onPathPressed;
  final Future<void> Function(String) _onCompletePressed;
  final Future<void> Function(String) _onRestorePressed;
  final VoidCallback _onAddPath;

  @override
  Widget build(BuildContext context) => _paths.isNotEmpty
      ? Padding(
          padding: EdgeInsets.fromLTRB(
            context.spacing.sm,
            context.spacing.sm,
            context.spacing.sm,
            context.spacing.s,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                FHomeStrings.of(context).home_paths_widget_header,
                style: context.typography.titleSmall.colored(context.colors.neutral.shade0),
              ),
              SizedBox(height: context.spacing.s),
              ..._paths
                  .mapIndexed(
                    (int index, UserPath path) => Padding(
                      padding: EdgeInsets.only(bottom: context.spacing.xs),
                      child: PathListTile(
                        onTap: () => _onPathPressed(path.id),
                        title: path.title,
                        status: path.status,
                        onCompletePressed: () => _onCompletePressed(path.id),
                        onRestorePressed: () => _onRestorePressed(path.id),
                      ),
                    ),
                  )
                  .toList(),
            ],
          ),
        )
      : _PathsEmptyCTA(onAddPath: _onAddPath);
}

class _PathsEmptyCTA extends StatelessWidget {
  const _PathsEmptyCTA({
    required VoidCallback onAddPath,
  }) : _onAddPath = onAddPath;

  final VoidCallback _onAddPath;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.all(context.spacing.sm),
    child: InkWell(
      onTap: _onAddPath,
      borderRadius: BorderRadius.circular(context.designSystem.radiusL),
      child: Ink(
        decoration: BoxDecoration(
          color: context.colors.neutral.shade80,
          borderRadius: BorderRadius.circular(context.designSystem.radiusL),
        ),
        padding: EdgeInsets.all(context.spacing.sm),
        child: Column(
          children: <Widget>[
            Ink(
              decoration: BoxDecoration(
                color: context.colors.neutral.shade70,
                borderRadius: BorderRadius.circular(context.designSystem.radiusM),
              ),
              padding: EdgeInsets.all(context.spacing.s),
              child: SvgPicture.asset(
                design_system_assets.Assets.images.svg.icons.path,
                width: context.spacing.m,
                height: context.spacing.m,
                colorFilter: ColorFilter.mode(
                  context.colors.neutral.shade30,
                  BlendMode.srcIn,
                ),
              ),
            ),
            SizedBox(height: context.spacing.sm),
            Text(
              FHomeStrings.of(context).home_paths_widget_empty_header,
              style: context.typography.titleSmall.colored(context.colors.neutral.shade0),
            ),
            SizedBox(height: context.spacing.xs),
            Text(
              FHomeStrings.of(context).home_paths_widget_empty_body,
              style: context.typography.bodyMedium.colored(context.colors.neutral.shade20),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ),
  );
}
