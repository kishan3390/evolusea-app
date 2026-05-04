import 'dart:io';

import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_vision_boards/domain/models/vision_board_details.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_dialog.dart';
import 'package:design_system/presentation/widgets/components/dor_divider.dart';
import 'package:design_system/presentation/widgets/components/dor_error_box.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_vision_boards/generated/l10n.dart';
import 'package:f_vision_boards/presentation/pages/vision_board_details_page/cubit/vision_board_details_cubit.dart';
import 'package:f_vision_boards/presentation/pages/vision_board_details_page/cubit/vision_board_details_event.dart';
import 'package:f_vision_boards/presentation/pages/vision_board_details_page/cubit/vision_board_details_state.dart';
import 'package:f_vision_boards/presentation/pages/vision_board_details_page/widget/notes_section_details.dart';
import 'package:f_vision_boards/presentation/pages/vision_board_details_page/widget/paths_section_details.dart';
import 'package:f_vision_boards/presentation/pages/vision_board_details_page/widget/wisdom_story_section_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class VisionBoardDetailsPage extends HookWidget {
  const VisionBoardDetailsPage({
    required this.visionBoardId,
    required this.onNoteTap,
    required this.onPathTap,
    required this.onWisdomStoryTap,
    required this.onVisionBoardEditTap,
    super.key,
  });

  final String visionBoardId;
  final NavigationCallbackWithParams<String> onNoteTap;
  final NavigationCallbackWithParams<String> onPathTap;
  final NavigationCallbackWithParams<String> onWisdomStoryTap;
  final NavigationCallbackWithParams<String> onVisionBoardEditTap;

  @override
  Widget build(BuildContext context) {
    final VisionBoardDetailsCubit visionBoardDetailsCubit = useBloc<VisionBoardDetailsCubit>();
    final VisionBoardDetailsState state = useBlocBuilder(visionBoardDetailsCubit);

    useOnStreamChange(
      visionBoardDetailsCubit.presentation,
      onData: (VisionBoardDetailsPresentationEvent event) => _listener(visionBoardDetailsCubit, event, context),
    );

    useOnce(() => visionBoardDetailsCubit.init(visionBoardId: visionBoardId));

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: context.colors.neutral.shade90,
      appBar: DorTopAppBar(
        hasBackArrow: true,
        onBackArrowPressed: () => Navigator.of(context).pop(),
        trailingIcon: state is! VisionBoardDetailsStateLoaded
            ? null
            : DorTopAppBarTrailingIcon(
                iconName: Assets.images.svg.icons.delete,
                onTap: () => _showDeleteVisionBoardDialog(
                  context,
                  visionBoardDetailsCubit.deleteVisionBoard,
                ),
                semanticsLabel: FVisionBoardsStrings.of(
                  context,
                ).vision_board_details_page_delete_vision_board_button_semantics_label,
              ),
      ),
      body: SafeArea(
        top: false,
        child: Stack(
          children: <Widget>[
            const _Background(),
            switch (state) {
              VisionBoardDetailsStateLoading() => const Center(
                child: DorLoader(),
              ),
              VisionBoardDetailsStateError() => DorErrorBox(
                onRetryPressed: () => visionBoardDetailsCubit.refresh(visionBoardId: visionBoardId),
              ),
              VisionBoardDetailsStateLoaded(visionBoardDetails: final VisionBoardDetails visionBoardDetails) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          SizedBox(height: MediaQuery.paddingOf(context).top + kToolbarHeight + context.spacing.xxl),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
                            child: Text(
                              visionBoardDetails.title,
                              style: context.typography.titleLarge,
                              textAlign: TextAlign.center,
                            ),
                          ),
                          if (visionBoardDetails.description != null) ...<Widget>[
                            SizedBox(height: context.spacing.xxl + context.spacing.xl),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
                              child: Text(
                                visionBoardDetails.description!,
                                style: context.typography.bodyLarge.colored(
                                  context.colors.neutral.shade20,
                                ),
                                textAlign: TextAlign.start,
                              ),
                            ),
                          ],
                          SizedBox(height: context.spacing.xxl),
                          if (visionBoardDetails.validPaths.isNotEmpty) ...<Widget>[
                            PathsSectionDetails(
                              paths: visionBoardDetails.validPaths,
                              onPathTap: onPathTap,
                            ),
                          ],
                          if (visionBoardDetails.validNotes.isNotEmpty) ...<Widget>[
                            SizedBox(height: context.spacing.xl),
                            NotesSectionDetails(
                              notes: visionBoardDetails.validNotes,
                              onNoteTap: onNoteTap,
                            ),
                          ],
                          if (visionBoardDetails.validWisdomStories.isNotEmpty) ...<Widget>[
                            SizedBox(height: context.spacing.xl),
                            WisdomStorySectionDetails(
                              wisdomStories: visionBoardDetails.validWisdomStories,
                              onWisdomStoryTap: onWisdomStoryTap,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const DorDivider(),
                  SizedBox(height: context.spacing.s),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
                    child: DorButton.outlined(
                      onPressed: () => onVisionBoardEditTap(context, visionBoardDetails.id),
                      text: FVisionBoardsStrings.of(context).vision_board_details_page_edit_button_label,
                    ),
                  ),
                  if (Platform.isAndroid) SizedBox(height: context.spacing.sm) else SizedBox(height: context.spacing.s),
                ],
              ),
            },
          ],
        ),
      ),
    );
  }

  void _showDeleteVisionBoardDialog(BuildContext context, Future<void> Function() onDelete) {
    showAdaptiveDialog<void>(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) => _DeleteVisionBoardWidget(onDelete: onDelete),
    );
  }

  void _listener(
    VisionBoardDetailsCubit visionBoardDetailsCubit,
    VisionBoardDetailsPresentationEvent event,
    BuildContext context,
  ) {
    switch (event) {
      case VisionBoardDeleted():
        context.showSnackBar(
          message: FVisionBoardsStrings.of(context).vision_board_delete_snackbar_message,
        );
        Navigator.of(context).popUntil(
          (Route<dynamic> route) => route.isFirst,
        );
      case VisionBoardDeleteError():
        context.showSnackBar(
          message: FVisionBoardsStrings.of(context).vision_board_delete_error_snackbar_message,
        );
    }
  }
}

class _DeleteVisionBoardWidget extends HookWidget {
  const _DeleteVisionBoardWidget({
    required this.onDelete,
  });

  final Future<void> Function() onDelete;

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool> isLoading = useState(false);
    final AnalyticsService analyticsService = getIt<AnalyticsService>();

    useOnce(() => analyticsService.logEvent(event: AnalyticsEventTypes.visionBoardDeleteInitiated));
    return DorDialog(
      titleIcon: Assets.images.svg.icons.delete,
      title: FVisionBoardsStrings.of(context).vision_board_details_page_delete_vision_board_dialog_title,
      message: FVisionBoardsStrings.of(context).vision_board_details_page_delete_vision_board_dialog_message,
      actions: <DorDialogAction>[
        DorDialogAction(
          onPressed: Navigator.of(context).pop,
          label: FVisionBoardsStrings.of(context).vision_board_details_page_delete_vision_board_dialog_action_cancel,
          enabled: !isLoading.value,
        ),
        DorDialogAction(
          isLoading: isLoading.value,
          onPressed: () async {
            isLoading.value = true;
            await onDelete();
            isLoading.value = false;
          },
          label: FVisionBoardsStrings.of(context).vision_board_details_page_delete_vision_board_dialog_action_discard,
        ),
      ],
    );
  }
}

class _Background extends StatelessWidget {
  const _Background();

  @override
  Widget build(BuildContext context) => PositionedDirectional(
    top: 0,
    start: 0,
    end: 0,
    child: Container(
      height: MediaQuery.of(context).size.height / 3,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            context.colors.primary.shade95,
            context.colors.neutral.shade90,
          ],
        ),
      ),
    ),
  );
}
