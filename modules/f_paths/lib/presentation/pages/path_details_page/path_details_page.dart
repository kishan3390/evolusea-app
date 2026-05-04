import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/presentation/language_provider/language_provider.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_dialog.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_paths/generated/l10n.dart';
import 'package:f_paths/presentation/pages/path_details_page/cubit/path_details_cubit.dart';
import 'package:f_paths/presentation/pages/path_details_page/cubit/path_details_event.dart';
import 'package:f_paths/presentation/pages/path_details_page/cubit/path_details_state.dart';
import 'package:f_paths/presentation/pages/path_details_page/widgets/path_details_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:design_system/presentation/widgets/components/dor_error_box.dart';

class PathDetailsPage extends HookWidget {
  const PathDetailsPage({required this.pathId, required this.popToRouteNameAfterEdit, super.key});

  final String pathId;
  final String? popToRouteNameAfterEdit;

  @override
  Widget build(BuildContext context) {
    final PathDetailsCubit pathDetailsCubit = useBloc<PathDetailsCubit>();
    final PathDetailsState state = useBlocBuilder(pathDetailsCubit);
    final LanguageProvider languageProvider = context.read<LanguageProvider>();

    useOnStreamChange(
      pathDetailsCubit.presentation,
      onData: (PathDetailsPresentationEvent event) => _listener(pathDetailsCubit, event, context),
    );

    useOnce(() => pathDetailsCubit.init(pathId: pathId));
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: context.colors.neutral.shade90,
      appBar: DorTopAppBar(
        hasBackArrow: true,
        onBackArrowPressed: () => Navigator.of(context).pop(),
        trailingIcon: state is! PathDetailsStateLoaded
            ? null
            : DorTopAppBarTrailingIcon(
                iconName: Assets.images.svg.icons.delete,
                onTap: () => _showDeleteNoteDialog(
                  context,
                  pathDetailsCubit.deletePath,
                ),
                semanticsLabel: FPathsStrings.of(context).path_details_page_delete_path_button_semantics_label,
              ),
      ),
      body: SafeArea(
        top: false,
        child: Stack(
          children: <Widget>[
            PositionedDirectional(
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
            ),
            switch (state) {
              PathDetailsStateLoading() => const Center(
                child: DorLoader(),
              ),
              PathDetailsStateError() => DorErrorBox(
                onRetryPressed: () => pathDetailsCubit.init(pathId: pathId),
              ),

              PathDetailsStateLoaded(path: final UserPath path, isLoading: final bool isLoading) => PathDetailsBody(
                path: path,
                languageProvider: languageProvider,
                pathDetailsCubit: pathDetailsCubit,
                isLoading: isLoading,
                popToRouteNameAfterEdit: popToRouteNameAfterEdit,
              ),
            },
          ],
        ),
      ),
    );
  }

  void _showDeleteNoteDialog(BuildContext context, Future<void> Function() onDelete) {
    showAdaptiveDialog<void>(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) => _DeletePathWidget(onDelete: onDelete),
    );
  }

  void _listener(PathDetailsCubit pathDetailsCubit, PathDetailsPresentationEvent event, BuildContext context) {
    switch (event) {
      case PathDeleted():
        context.showSnackBar(
          message: FPathsStrings.of(context).path_delete_snackbar_message,
        );
        Navigator.of(context).popUntil(
          (Route<dynamic> route) =>
              popToRouteNameAfterEdit != null ? route.settings.name == popToRouteNameAfterEdit : route.isFirst,
        );
      case PathError():
        context.showSnackBar(
          message: FPathsStrings.of(context).path_error_snackbar_message,
        );
    }
  }
}

class _DeletePathWidget extends HookWidget {
  const _DeletePathWidget({
    required this.onDelete,
  });

  final Future<void> Function() onDelete;

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool> isLoading = useState(false);
    final AnalyticsService analyticsService = getIt<AnalyticsService>();

    useOnce(() => analyticsService.logEvent(event: AnalyticsEventTypes.pathDeleteInitiated));
    return DorDialog(
      titleIcon: Assets.images.svg.icons.pathRemove,
      title: FPathsStrings.of(context).path_details_page_delete_path_dialog_title,
      message: FPathsStrings.of(context).path_details_page_delete_path_dialog_message,
      actions: <DorDialogAction>[
        DorDialogAction(
          onPressed: Navigator.of(context).pop,
          label: FPathsStrings.of(context).path_details_page_delete_path_dialog_action_cancel,
          enabled: !isLoading.value,
        ),
        DorDialogAction(
          isLoading: isLoading.value,
          onPressed: () async {
            isLoading.value = true;
            await onDelete();
            isLoading.value = false;
            Navigator.of(context).pop();
          },
          label: FPathsStrings.of(context).path_details_page_delete_path_dialog_action_discard,
        ),
      ],
    );
  }
}
