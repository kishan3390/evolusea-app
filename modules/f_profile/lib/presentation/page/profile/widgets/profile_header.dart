import 'package:core/utils/navigation_callback.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_card.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_profile/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    required String username,
    required String location,
    required String belief,
    required bool isPremium,
    required NavigationCallback onGoPremiumPressed,
    required VoidCallback onGoToManagePremium,
    super.key,
  }) : _username = username,
       _location = location,
       _belief = belief,
       _isPremium = isPremium,
       _onGoPremiumPressed = onGoPremiumPressed,
       _onGoToManagePremium = onGoToManagePremium;

  final String _username;
  final String _location;
  final String _belief;
  final bool _isPremium;
  final NavigationCallback _onGoPremiumPressed;
  final VoidCallback _onGoToManagePremium;
  @override
  Widget build(BuildContext context) => _ProfileHeaderContent(
    username: _username,
    location: _location,
    belief: _belief,
    isPremium: _isPremium,
    onGoPremiumPressed: _onGoPremiumPressed,
    onGoToManagePremium: _onGoToManagePremium,
  );
}

class _ProfileHeaderContent extends StatelessWidget {
  const _ProfileHeaderContent({
    required this.username,
    required this.location,
    required this.belief,
    required this.isPremium,
    required this.onGoPremiumPressed,
    required this.onGoToManagePremium,
  });

  final String username;
  final String location;
  final String belief;
  final bool isPremium;
  final NavigationCallback onGoPremiumPressed;
  final VoidCallback onGoToManagePremium;
  @override
  Widget build(BuildContext context) => Stack(
    children: <Widget>[
      // Background (positioned to match content size)
      Positioned.fill(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const <double>[0.1, .8],
              colors: <Color>[
                context.colors.primary.shade40,
                context.colors.primary.shade50,
              ],
            ),
          ),
        ),
      ),
      Positioned.fill(
        child: ShaderMask(
          shaderCallback: (Rect bounds) => LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[
              context.colors.primary.shade60,
              context.colors.primary.shade50,
            ],
          ).createShader(bounds),
          blendMode: BlendMode.srcIn,
          child: SvgPicture.asset(
            Assets.images.illustrations.wavesBackground,
            fit: BoxFit.cover,
          ),
        ),
      ),

      // Content (determines the size)
      SafeArea(
        bottom: false,
        minimum: EdgeInsets.only(
          left: context.spacing.sm,
          right: context.spacing.sm,
          top: context.spacing.sm,
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(height: context.spacing.sm),
              _ProfileAvatar(username: username),
              SizedBox(height: context.spacing.s),
              Text(
                username,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: context.typography.titleMedium.colored(
                  context.colors.neutral.shade100,
                ),
              ),
              SizedBox(height: context.spacing.xxs),
              _ProfileBeliefLocationSection(
                location: location,
                belief: belief,
              ),
              SizedBox(height: context.spacing.s),
              _PremiumButton(
                onGoPremiumPressed: onGoPremiumPressed,
                isPremium: isPremium,
                onGoToManagePremium: onGoToManagePremium,
              ),
              SizedBox(height: context.spacing.sm),
            ],
          ),
        ),
      ),
    ],
  );
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.username});

  final String username;

  @override
  Widget build(BuildContext context) {
    const double designScreenWidth = 360;
    final double currentScreenWidth = MediaQuery.sizeOf(context).width;
    final double avatarSizeScale = currentScreenWidth / designScreenWidth;
    final double avatarSize = avatarSizeScale * context.spacing.xxl;
    final double avatarPadding = avatarSizeScale * context.spacing.xs;

    return ExcludeSemantics(
      child: Container(
        padding: EdgeInsets.all(avatarPadding),
        decoration: BoxDecoration(
          color: context.colors.tertiary.shade95,
          borderRadius: BorderRadius.circular(context.designSystem.radiusM),
        ),
        child: Container(
          height: avatarSize,
          width: avatarSize,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              username.characters.first.toUpperCase(),
              style: context.typography.headlineSmall.colored(context.colors.tertiary.shade50),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileBeliefLocationSection extends StatelessWidget {
  const _ProfileBeliefLocationSection({
    required this.location,
    required this.belief,
  });

  final String location;
  final String belief;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    child: Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: context.spacing.sm,
      runSpacing: context.spacing.xxs,
      children: <Widget>[
        MergeSemantics(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SvgPicture.asset(
                Assets.images.svg.icons.waves,
                colorFilter: ColorFilter.mode(context.colors.tertiary.shade80, BlendMode.srcIn),
                width: context.spacing.sm,
                height: context.spacing.sm,
                excludeFromSemantics: true,
              ),
              SizedBox(width: context.spacing.xxs),
              Flexible(
                child: Semantics(
                  label: FProfileStrings.current.belief_system_header_label,
                  child: Text(
                    belief,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.typography.bodySmall.colored(
                      context.colors.neutral.shade90,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        MergeSemantics(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SvgPicture.asset(
                Assets.images.svg.icons.public,
                colorFilter: ColorFilter.mode(context.colors.tertiary.shade80, BlendMode.srcIn),
                width: context.spacing.sm,
                height: context.spacing.sm,
                excludeFromSemantics: true,
              ),
              SizedBox(width: context.spacing.xxs),
              Flexible(
                child: Semantics(
                  label: FProfileStrings.current.country_header_label,
                  child: Text(
                    location,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: context.typography.bodySmall.colored(
                      context.colors.neutral.shade90,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _PremiumButton extends StatelessWidget {
  const _PremiumButton({required this.onGoPremiumPressed, required this.isPremium, required this.onGoToManagePremium});

  final NavigationCallback onGoPremiumPressed;
  final bool isPremium;
  final VoidCallback onGoToManagePremium;
  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Semantics(
      button: true,
      child: DorCard.filled(
        borderRadius: context.designSystem.radiusL,
        child: InkWell(
          onTap: isPremium ? onGoToManagePremium : () => onGoPremiumPressed(context),
          borderRadius: BorderRadius.circular(context.designSystem.radiusL),
          child: Padding(
            padding: EdgeInsets.all(context.spacing.xs),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.colors.tertiary.shade95,
                  ),
                  padding: EdgeInsets.all(context.spacing.xxs),
                  child: SvgPicture.asset(
                    Assets.images.svg.icons.crystal,
                    colorFilter: ColorFilter.mode(context.colors.tertiary.shade50, BlendMode.srcIn),
                    height: context.spacing.sm,
                    width: context.spacing.sm,
                  ),
                ),
                SizedBox(width: context.spacing.xs),
                Flexible(
                  child: Text(
                    isPremium
                        ? FProfileStrings.of(context).profile_page_premium_manage_button_label
                        : FProfileStrings.of(context).profile_page_premium_button_label,
                    textAlign: TextAlign.center,
                    style: context.typography.labelMedium.colored(
                      context.colors.primary.shade20,
                    ),
                  ),
                ),
                SizedBox(width: context.spacing.xs),
                SvgPicture.asset(
                  Assets.images.svg.icons.navigateNext,
                  colorFilter: ColorFilter.mode(context.colors.primary, BlendMode.srcIn),
                  width: context.spacing.sm,
                  height: context.spacing.sm,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
