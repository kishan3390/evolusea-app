import 'package:core/utils/hooks/use_once.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_paths/domain/models/create_path_request.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/presentation/widgets/components/dor_dialog.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_paths/generated/l10n.dart';
import 'package:f_paths/presentation/pages/add_new_note_page/cubit/add_new_path_form_cubit.dart';
import 'package:f_paths/presentation/pages/add_new_note_page/cubit/add_new_path_presentation_event.dart';
import 'package:f_paths/presentation/pages/add_new_note_page/widgets/new_path_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:f_paths/presentation/pages/add_new_note_page/cubit/add_new_path_form_state.dart';
import 'package:f_paths/presentation/pages/add_new_note_page/cubit/add_new_path_state.dart';
import 'package:f_paths/presentation/pages/add_new_note_page/cubit/add_new_path_cubit.dart';

class AddNewPathPage extends HookWidget {
  const AddNewPathPage({required this.path, required this.popToRouteName, super.key});

  final UserPath? path;
  final String? popToRouteName;

  @override
  Widget build(BuildContext context) {
    final AddNewPathFormCubit addNewPathFormCubit = useBloc<AddNewPathFormCubit>();
    final AddNewPathCubit cubit = useBloc<AddNewPathCubit>();
    final AddNewPathState state = useBlocBuilder(cubit);
    final AddNewPathFormState formState = useBlocBuilder(addNewPathFormCubit);

    final bool isEditMode = path != null;

    useOnce(() {
      cubit.init(isEditMode: isEditMode);
      addNewPathFormCubit.init(path: path);
    });

    useOnStreamChange(
      cubit.presentation,
      onData: (AddNewPathPresentationEvent event) => _listener(cubit, event, context),
    );

    final bool hasUnsavedChanges = _hasUnsavedChanges(formState, path);

    return PopScope(
      canPop: !hasUnsavedChanges,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (!didPop && hasUnsavedChanges) {
          isEditMode ? _showDiscardChangesDialog(context) : _showDiscardPathDialog(context, cubit.logPathDiscarded);
        }
      },
      child: DorScaffold(
        showAppBar: true,
        appBar: DorTopAppBar(
          title: isEditMode
              ? FPathsStrings.of(context).edit_path_page_title
              : FPathsStrings.of(context).new_path_page_title,
          trailingIcon: DorTopAppBarTrailingIcon(
            iconName: Assets.images.svg.icons.close,
            onTap: () {
              if (hasUnsavedChanges) {
                isEditMode
                    ? _showDiscardChangesDialog(context)
                    : _showDiscardPathDialog(context, cubit.logPathDiscarded);
              } else {
                Navigator.of(context).pop();
              }
            },
            semanticsLabel: FPathsStrings.of(context).new_path_page_trailing_icon_semantics_label,
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
            child: NewPathForm(
              path: path,
              addNewPathFormCubit: addNewPathFormCubit,
              state: state,
              onSubmit: () => isEditMode
                  ? cubit.updatePath(
                      CreatePathRequest(
                        title: addNewPathFormCubit.state.titleField.value!,
                        description: addNewPathFormCubit.state.descriptionField.value,
                        date: addNewPathFormCubit.state.dateField.value!,
                      ),
                      path!.id,
                    )
                  : cubit.createPath(
                      CreatePathRequest(
                        title: addNewPathFormCubit.state.titleField.value!,
                        description: addNewPathFormCubit.state.descriptionField.value,
                        date: addNewPathFormCubit.state.dateField.value!,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  bool _hasUnsavedChanges(AddNewPathFormState formState, UserPath? path) {
    if (path != null) {
      final bool descriptionChanged = (path.description == null || path.description!.isEmpty)
          ? (formState.descriptionField.value != null && formState.descriptionField.value!.isNotEmpty)
          : formState.descriptionField.value != path.description;
      return formState.titleField.value != path.title || descriptionChanged || formState.dateField.value != path.date;
    }
    final bool hasTitle = formState.titleField.value != null && formState.titleField.value!.trim().isNotEmpty;
    final bool hasDescription =
        formState.descriptionField.value != null && formState.descriptionField.value!.trim().isNotEmpty;
    final bool hasDate = formState.dateField.value != null;
    return hasTitle || hasDescription || hasDate;
  }

  void _showDiscardPathDialog(BuildContext context, VoidCallback onDiscard) {
    showAdaptiveDialog<void>(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) => DorDialog(
        titleIcon: Assets.images.svg.icons.addPath,
        title: FPathsStrings.of(context).new_path_page_discard_changes_dialog_title,
        message: FPathsStrings.of(context).new_path_page_discard_changes_dialog_message,
        actions: <DorDialogAction>[
          DorDialogAction(
            onPressed: Navigator.of(context).pop,
            label: FPathsStrings.of(context).new_path_page_discard_changes_dialog_action_cancel,
          ),
          DorDialogAction(
            onPressed: () {
              onDiscard();
              Navigator.of(context).popUntil((Route<dynamic> route) => route.isFirst);
            },
            label: FPathsStrings.of(context).new_path_page_discard_changes_dialog_action_discard,
          ),
        ],
      ),
    );
  }

  void _showDiscardChangesDialog(BuildContext context) {
    showAdaptiveDialog<void>(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) => DorDialog(
        titleIcon: Assets.images.svg.icons.pathEdit,
        title: FPathsStrings.of(context).new_path_page_discard_edit_dialog_title,
        message: FPathsStrings.of(context).new_path_page_discard_edit_dialog_message,
        actions: <DorDialogAction>[
          DorDialogAction(
            onPressed: Navigator.of(context).pop,
            label: FPathsStrings.of(context).new_path_page_discard_edit_dialog_action_cancel,
          ),
          DorDialogAction(
            onPressed: () {
              Navigator.of(context).popUntil(
                (Route<dynamic> route) =>
                    popToRouteName != null ? route.settings.name == popToRouteName : route.isFirst,
              );
            },
            label: FPathsStrings.of(context).new_path_page_discard_edit_dialog_action_discard,
          ),
        ],
      ),
    );
  }

  void _listener(AddNewPathCubit cubit, AddNewPathPresentationEvent event, BuildContext context) {
    switch (event) {
      case AddNewPathSuccess():
        Navigator.of(context).popUntil(
          (Route<dynamic> route) => popToRouteName != null ? route.settings.name == popToRouteName : route.isFirst,
        );
        context.showSnackBar(
          message: FPathsStrings.of(context).path_added_snackbar_message,
        );
      case PathUpdated():
        Navigator.of(context).popUntil(
          (Route<dynamic> route) => popToRouteName != null ? route.settings.name == popToRouteName : route.isFirst,
        );
        context.showSnackBar(
          message: FPathsStrings.of(context).path_updated_snackbar_message,
        );
      case AddNewPathFailure():
        context.showSnackBar(
          message: FPathsStrings.of(context).new_path_page_failure_snackbar_message,
        );
    }
  }
}
