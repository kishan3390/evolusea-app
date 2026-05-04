import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_divider.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NoteListTile extends StatelessWidget {
  const NoteListTile({
    required String icon,
    required String title,
    required String secondaryTitle,
    required String? description,
    required VoidCallback onTap,
    Widget? action,

    super.key,
  }) : _onTap = onTap,
       _icon = icon,
       _title = title,
       _secondaryTitle = secondaryTitle,
       _description = description,
       _action = action;

  final String _icon;
  final String _title;
  final Widget? _action;
  final String _secondaryTitle;
  final String? _description;
  final VoidCallback _onTap;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Expanded(
            child: Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(context.designSystem.radiusM),
              child: InkWell(
                onTap: _onTap,
                borderRadius: BorderRadius.circular(context.designSystem.radiusM),
                child: DecoratedBox(
                  position: DecorationPosition.foreground,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(context.designSystem.radiusM),
                    border: Border.all(
                      color: context.colors.secondary.shade40,
                      width: 0.5,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      _NoteMoodSection(
                        icon: _icon,
                        title: _title,
                        action: _action,
                      ),
                      DorDivider(
                        color: context.colors.neutral.shade40,
                        thickness: 0.5,
                      ),
                      _NoteTextSection(
                        secondaryTitle: _secondaryTitle,
                        description: _description,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ],
  );
}

class _NoteMoodSection extends StatelessWidget {
  const _NoteMoodSection({
    required String icon,
    required String title,
    required Widget? action,
  }) : _icon = icon,
       _title = title,
       _action = action;

  final String _icon;
  final String _title;
  final Widget? _action;

  @override
  Widget build(BuildContext context) {
    final double iconSize = context.spacing.ml + (context.spacing.s * 2);

    /// The Stack is used instead of the IntrinsicHeight widget to improve performance.
    /// Because the _action widget can have varying heights, so the mood icon container
    /// would not be able to stretch to match its height.
    return Stack(
      children: <Widget>[
        // Background for icon section
        Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          width: iconSize,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(context.designSystem.radiusM),
              ),
              border: Border(
                right: BorderSide(
                  color: context.colors.secondary.shade40,
                  width: 0.5,
                ),
              ),
              color: context.colors.secondary.shade90,
            ),
          ),
        ),
        // Background for text section
        Positioned(
          left: iconSize,
          top: 0,
          right: 0,
          bottom: 0,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(context.designSystem.radiusM),
              ),
              color: context.colors.neutral.shade99,
            ),
          ),
        ),
        // Content
        Row(
          children: <Widget>[
            SizedBox(
              width: iconSize,
              child: Center(
                child: SvgPicture.asset(
                  _icon,
                  height: context.spacing.ml,
                  width: context.spacing.ml,
                  fit: BoxFit.contain,
                  colorFilter: ColorFilter.mode(
                    context.colors.secondary.shade50,
                    BlendMode.srcIn,
                  ),
                  excludeFromSemantics: true,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: context.spacing.s,
                  vertical: context.spacing.xs,
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            DesignSystemStrings.of(context).note_list_tile_title,
                            style: context.typography.bodySmall.colored(context.colors.neutral.shade30),
                          ),
                          Text(
                            _title,
                            style: context.typography.labelLarge.colored(context.colors.neutral.shade0),
                          ),
                        ],
                      ),
                    ),
                    _action ??
                        Padding(
                          padding: EdgeInsets.only(left: context.spacing.xs),
                          child: SvgPicture.asset(
                            Assets.images.svg.icons.navigateNext,
                            height: context.spacing.sm,
                            width: context.spacing.sm,
                            fit: BoxFit.contain,
                            colorFilter: ColorFilter.mode(
                              context.colors.primary,
                              BlendMode.srcIn,
                            ),
                            excludeFromSemantics: true,
                          ),
                        ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _NoteTextSection extends StatelessWidget {
  const _NoteTextSection({
    required String secondaryTitle,
    required String? description,
  }) : _secondaryTitle = secondaryTitle,
       _description = description;

  final String _secondaryTitle;
  final String? _description;

  @override
  Widget build(BuildContext context) => Container(
    constraints: const BoxConstraints(minHeight: 128),
    decoration: BoxDecoration(
      color: context.colors.neutral.shade0.withValues(alpha: 0.04),
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(context.designSystem.radiusM),
        bottomRight: Radius.circular(context.designSystem.radiusM),
      ),
    ),
    padding: EdgeInsets.all(context.spacing.sm),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          _secondaryTitle,
          style: context.typography.labelMedium.colored(context.colors.neutral.shade20),
        ),
        if (_description != null) ...<Widget>[
          SizedBox(height: context.spacing.s),
          Text(
            _description,
            style: context.typography.bodyMedium.colored(context.colors.neutral.shade20),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    ),
  );
}
