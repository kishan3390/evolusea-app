import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:f_home/generated/assets.gen.dart';
import 'package:design_system/generated/assets.gen.dart' as design_system_assets;
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_home/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeParallaxAppBar extends StatelessWidget {
  const HomeParallaxAppBar({
    required String quoteText,
    required VoidCallback onViewAllQuotesPressed,
    required VoidCallback onShareQuotePressed,
    required bool canAccessAllQuotes,
    super.key,
  }) : _quoteText = quoteText,
       _onViewAllQuotesPressed = onViewAllQuotesPressed,
       _onShareQuotePressed = onShareQuotePressed,
       _canAccessAllQuotes = canAccessAllQuotes;

  final String _quoteText;
  final VoidCallback _onViewAllQuotesPressed;
  final VoidCallback _onShareQuotePressed;
  final bool _canAccessAllQuotes;

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double expandedHeight = screenHeight / 2.25;

    return SliverAppBar(
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
      expandedHeight: expandedHeight,
      collapsedHeight: kToolbarHeight,
      backgroundColor: context.colors.primary.shade50,
      elevation: 0,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        expandedTitleScale: 1.0,
        titlePadding: EdgeInsets.zero,
        collapseMode: CollapseMode.parallax,
        title: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final double maxExtent = expandedHeight + MediaQuery.paddingOf(context).top;
            final double minExtent = kToolbarHeight + MediaQuery.paddingOf(context).top;
            final double currentExtent = constraints.maxHeight;
            final double percentage = ((currentExtent - minExtent) / (maxExtent - minExtent)).clamp(0.0, 1.0);
            final bool isCollapsed = percentage < 0.1;

            return _ParallaxContent(
              percentage: percentage,
              isCollapsed: isCollapsed,
              quoteText: _quoteText,
              onViewAllQuotesPressed: _onViewAllQuotesPressed,
              onShareQuotePressed: _onShareQuotePressed,
              canAccessAllQuotes: _canAccessAllQuotes,
            );
          },
        ),
        background: _GradientBackground(),
      ),
    );
  }
}

class _GradientBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: const <double>[0.1, .8],
        colors: <Color>[
          context.colors.primary.shade60,
          context.colors.primary.shade50,
        ],
      ),
    ),
  );
}

class _ParallaxContent extends StatelessWidget {
  const _ParallaxContent({
    required this.percentage,
    required this.isCollapsed,
    required this.quoteText,
    required this.onViewAllQuotesPressed,
    required this.onShareQuotePressed,
    required this.canAccessAllQuotes,
  });

  final double percentage;
  final bool isCollapsed;
  final String quoteText;
  final VoidCallback onViewAllQuotesPressed;
  final VoidCallback onShareQuotePressed;
  final bool canAccessAllQuotes;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (BuildContext context, BoxConstraints constraints) => Stack(
      clipBehavior: Clip.none,
      fit: StackFit.expand,
      children: <Widget>[
        // Parallax layers - fade out when collapsing
        Opacity(
          opacity: percentage,
          child: Stack(
            fit: StackFit.expand,
            clipBehavior: Clip.none,
            children: <Widget>[
              _ParallaxLayer(
                initialBottomOffset: 4 * context.spacing.xl + context.spacing.sm,
                assetPath: Assets.images.svg.homeParallax.firstLayer,
                percentage: percentage,
                speed: 1.5,
                isBall: true,
              ),
              _ParallaxLayer(
                initialBottomOffset: 3 * context.spacing.xl,
                assetPath: Assets.images.svg.homeParallax.secondLayer,
                percentage: percentage,
                speed: 1.2,
              ),
              _ParallaxLayer(
                initialBottomOffset: 2 * context.spacing.xl,
                assetPath: Assets.images.svg.homeParallax.thirdLayer,
                percentage: percentage,
                speed: .7,
              ),
              _ParallaxLayer(
                initialBottomOffset: context.spacing.xxs,
                assetPath: Assets.images.svg.homeParallax.forthLayer,
                percentage: percentage,
                speed: .8,
              ),
              _ParallaxLayer(
                initialBottomOffset: 0,
                assetPath: Assets.images.svg.homeParallax.fifthLayer,
                percentage: percentage,
                speed: .6,
              ),
            ],
          ),
        ),
        // Logo - always visible, scales and moves
        _LogoWithQuote(
          quoteText,
          percentage,
        ),

        // Collapsed AppBar overlay - fade in when collapsing
        if (isCollapsed)
          ColoredBox(
            color: context.colors.primary.shade50,
            child: SafeArea(
              child: SizedBox(
                height: kToolbarHeight,
                child: Center(
                  child: SvgPicture.asset(
                    design_system_assets.Assets.images.svg.icons.appLogo,
                    height: context.spacing.l,
                    colorFilter: ColorFilter.mode(
                      context.colors.neutral.shade100,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
          ),

        if (!isCollapsed)
          canAccessAllQuotes
              ? _QuoteButtonsRow(
                  onViewAllQuotesPressed,
                  onShareQuotePressed,
                  canAccessAllQuotes,
                )
              : _ShareQuoteButton(onShareQuotePressed),
      ],
    ),
  );
}

class _ParallaxLayer extends StatelessWidget {
  const _ParallaxLayer({
    required this.assetPath,
    required this.percentage,
    required this.speed,
    required this.initialBottomOffset,
    this.isBall = false,
  });

  final double initialBottomOffset;
  final String assetPath;
  final double percentage;
  final double speed;
  // first layer dot can't be expanded in width hence this property
  final bool isBall;

  @override
  Widget build(BuildContext context) => Positioned(
    left: 0,
    right: 0,
    bottom: initialBottomOffset,
    child: Transform.translate(
      offset: Offset(0, -((1 - percentage) * 100 * speed)),
      child: SvgPicture.asset(
        assetPath,
        fit: isBall ? BoxFit.none : BoxFit.fitWidth,
      ),
    ),
  );
}

class _LogoWithQuote extends StatelessWidget {
  const _LogoWithQuote(
    this.quoteText,
    this.percentage,
  );

  final String quoteText;
  final double percentage;

  @override
  Widget build(BuildContext context) => Positioned(
    left: context.spacing.sm,
    right: context.spacing.sm,
    top: context.spacing.xxl - ((1 - percentage) * 200),
    child: SafeArea(
      child: Opacity(
        opacity: percentage.clamp(0.0, 1.0),
        child: Transform.scale(
          scale: 0.7 + (percentage * 0.3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SvgPicture.asset(
                design_system_assets.Assets.images.svg.icons.appLogo,
                height: context.spacing.xl,
                colorFilter: ColorFilter.mode(
                  context.colors.neutral.shade100,
                  BlendMode.srcIn,
                ),
              ),
              Text(
                '"$quoteText"',
                style: context.typography.titleMedium.colored(
                  context.colors.neutral.shade100,
                ),
                maxLines: 5,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _QuoteButtonsRow extends StatelessWidget {
  const _QuoteButtonsRow(
    this.onViewAllQuotesPressed,
    this.onShareQuotePressed,
    this.canAccessAllQuotes,
  );

  final VoidCallback onViewAllQuotesPressed;
  final VoidCallback onShareQuotePressed;
  final bool canAccessAllQuotes;

  @override
  Widget build(BuildContext context) => Positioned(
    left: context.spacing.ml,
    right: context.spacing.ml,
    height: context.spacing.xl,
    bottom: context.spacing.sm,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: context.spacing.xs,
      children: <Widget>[
        Expanded(
          child: DorButton.outlined(
            onPressed: onViewAllQuotesPressed,
            text: FHomeStrings.of(context).home_appbar_view_all_quotes_button,
            activeContentColor: context.colors.neutral.shade100,
            activeOutlineColor: context.colors.neutral.shade100,
          ),
        ),
        Expanded(
          child: DorButton.filled(
            onPressed: onShareQuotePressed,
            text: FHomeStrings.of(context).home_appbar_share_quote_button,
            activeContentColor: context.colors.primary.shade20,
            activeBackgroundColor: context.colors.neutral.shade100,
          ),
        ),
      ],
    ),
  );
}

class _ShareQuoteButton extends StatelessWidget {
  const _ShareQuoteButton(this.onShareQuotePressed);

  final VoidCallback onShareQuotePressed;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.bottomCenter,
    child: Padding(
      padding: EdgeInsets.only(bottom: context.spacing.sm),
      child: DorButton.filled(
        onPressed: onShareQuotePressed,
        text: FHomeStrings.of(context).home_appbar_share_quote_button,
        activeContentColor: context.colors.primary.shade20,
        activeBackgroundColor: context.colors.neutral.shade100,
      ),
    ),
  );
}
