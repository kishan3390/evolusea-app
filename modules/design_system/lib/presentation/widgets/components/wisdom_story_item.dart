import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_cached_image.dart';
import 'package:design_system/presentation/widgets/components/dor_card.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WisdomStoryItem extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String timeToRead;
  final VoidCallback onTap;

  const WisdomStoryItem({
    required this.title,
    required this.imageUrl,
    required this.timeToRead,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final TextStyle titleStyle = context.typography.labelMedium.colored(context.colors.neutral.shade0);
    final double fontSize = titleStyle.fontSize!;
    final double heightFactor = titleStyle.height!;
    final double twoLineMinHeight = fontSize * heightFactor * 2;

    return DorCard.outlined(
      borderColor: context.colors.secondary.shade40,
      borderRadius: context.designSystem.radiusM,
      backgroundColor: context.colors.neutral.shade99,
      child: Stack(
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(context.designSystem.radiusM)),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: DorCachedImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Divider(
                color: context.colors.secondary.shade40,
                height: 0.5,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.spacing.s, vertical: context.spacing.xs),
                child: Container(
                  constraints: BoxConstraints(minHeight: twoLineMinHeight),
                  alignment: Alignment.centerLeft,
                  child: Text(
                    title,
                    style: titleStyle,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ),
              ),
              Divider(
                color: context.colors.secondary.shade40,
                height: 0.5,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.spacing.s, vertical: context.spacing.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    SvgPicture.asset(Assets.images.svg.icons.clock, excludeFromSemantics: true),
                    SizedBox(width: context.spacing.xxs),
                    Expanded(
                      child: Text(
                        timeToRead,
                        style: context.typography.bodySmall.colored(context.colors.neutral.shade20),
                      ),
                    ),
                    SvgPicture.asset(
                      Assets.images.svg.icons.navigateNext,
                      excludeFromSemantics: true,
                      colorFilter: ColorFilter.mode(context.colors.primary.shade20, BlendMode.srcIn),
                    ),
                  ],
                ),
              ),
            ],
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
      ),
    );
  }
}
