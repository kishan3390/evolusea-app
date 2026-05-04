import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:d_vision_boards/domain/models/vision_board_simple.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_empty_list_placeholder.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_rounded_container.dart';
import 'package:design_system/presentation/widgets/components/go_premium_banner.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_state.dart';
import 'package:design_system/presentation/widgets/pagination/dor_paginated_page.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_vision_boards/generated/l10n.dart';
import 'package:f_vision_boards/presentation/pages/vision_boards_page/cubit/vision_boards_cubit.dart';
import 'package:f_vision_boards/presentation/state_management/go_premium_banner_cubit/vision_board_premium_banner_cubit.dart';
import 'package:f_vision_boards/presentation/state_management/go_premium_banner_cubit/vision_board_premium_banner_state.dart';
import 'package:f_vision_boards/presentation/widgets/vision_board_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class VisionBoardsPage extends HookWidget {
  const VisionBoardsPage({
    required this.onGoPremiumPressed,
    required this.onAddNewVisionBoardPressed,
    required this.onVisionBoardTap,
    super.key,
  });

  final void Function(BuildContext) onGoPremiumPressed;
  final NavigationCallback onAddNewVisionBoardPressed;
  final NavigationCallbackWithParams<String> onVisionBoardTap;

  @override
  Widget build(BuildContext context) {
    useAutomaticKeepAlive();
    final VisionBoardsCubit cubit = useBloc<VisionBoardsCubit>();
    final DorPaginatedPageState<VisionBoardSimple> state = useBlocBuilder(cubit);

    final VisionBoardPremiumBannerCubit visionBoardPremiumBannerCubit = useBloc<VisionBoardPremiumBannerCubit>();
    final VisionBoardPremiumBannerState visionBoardPremiumBannerState = useBlocBuilder(visionBoardPremiumBannerCubit);

    useOnce(visionBoardPremiumBannerCubit.init);

    final ValueNotifier<int> itemsCount = ValueNotifier<int>(cubit.maxItems);

    useEffect(() {
      itemsCount.value = cubit.maxItems;
      return null;
    }, <Object?>[state]);

    return Scaffold(
      body: Stack(
        children: <Widget>[
          Column(
            children: <Widget>[
              ValueListenableBuilder<int>(
                valueListenable: itemsCount,
                builder: (BuildContext context, int count, Widget? child) => _Header(itemsCount: count),
              ),
              Expanded(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: context.colors.primary.shade50,
                  ),
                  child: DorRoundedContainer(
                    padding: EdgeInsets.only(top: context.spacing.xs),
                    child: DorPaginatedPage<VisionBoardsCubit, VisionBoardSimple>(
                      separatorHeight: context.spacing.m,
                      listPadding: EdgeInsetsDirectional.only(
                        top: context.spacing.sm,
                        start: context.spacing.sm,
                        end: context.spacing.sm,
                        bottom: context.spacing.xxl + context.spacing.s,
                      ),
                      blocFactory: () => cubit,
                      itemBuilder: (BuildContext context, List<VisionBoardSimple> visionBoards, int index) {
                        final VisionBoardSimple visionBoard = visionBoards[index];
                        return VisionBoardListTile(
                          visionBoard: visionBoard,
                          onTap: () => onVisionBoardTap(context, visionBoard.id),
                        );
                      },
                      emptyBuilder: (BuildContext context) => EmptyListPlaceholder(
                        title: FVisionBoardsStrings.of(context).boards_page_empty_state_title,
                        description: FVisionBoardsStrings.of(context).boards_page_empty_state_description,
                        icon: Assets.images.svg.icons.folderSpecial,
                        bottomOffset: context.spacing.xxl,
                      ),
                      fullPageLoadingBuilder: (BuildContext context) => const DorLoader(),
                      listItemLoadingBuilder: (BuildContext context) => const DorLoader(),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: context.spacing.sm,
            left: 0,
            right: 0,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
              child: switch (visionBoardPremiumBannerState) {
                VisionBoardPremiumBannerStateAccessGranted() => DorButton.filled(
                  onPressed: () => onAddNewVisionBoardPressed(context),
                  text: FVisionBoardsStrings.of(context).boards_page_create_new_board_button_label,
                ),
                VisionBoardPremiumBannerStateAccessDenied() => GoPremiumBanner(onGoPremiumPressed: onGoPremiumPressed),
                VisionBoardPremiumBannerStateIdle() => const SizedBox.shrink(),
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.itemsCount,
  });

  final int itemsCount;

  @override
  Widget build(BuildContext context) {
    final FVisionBoardsStrings strings = FVisionBoardsStrings.of(context);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Semantics(
      header: true,
      child: Container(
        width: double.infinity,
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
          image: DecorationImage(
            image: Assets.images.illustrations.wavesBackgroundImage.provider(),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            left: context.spacing.sm,
            right: context.spacing.sm,
            bottom: context.spacing.sm,
            top: MediaQuery.paddingOf(context).top + context.spacing.ml,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              SvgPicture.asset(
                width: context.spacing.xl,
                height: context.spacing.xl,
                Assets.images.svg.icons.folderSpecial,
                colorFilter: ColorFilter.mode(
                  context.colors.tertiary.shade99,
                  BlendMode.srcIn,
                ),
                excludeFromSemantics: true,
              ),
              SizedBox(height: context.spacing.xs),
              Text(
                strings.boards_page_title,
                style: context.typography.titleLarge.colored(context.colors.neutral.shade100),
              ),
              SizedBox(height: context.spacing.xs),
              Text(
                strings.boards_page_subtitle(itemsCount),
                style: context.typography.bodySmall.colored(context.colors.neutral.shade90),
              ),
              SizedBox(height: context.spacing.ml),
            ],
          ),
        ),
      ),
    );
  }
}
