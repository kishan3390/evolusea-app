import 'package:core/presentation/language_provider/language_provider.dart';
import 'package:core/utils/extensions/date_time_extension.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:design_system/presentation/widgets/components/day_label_wrapper.dart';
import 'package:design_system/presentation/widgets/components/dor_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:design_system/presentation/widgets/components/dor_radio.dart';
import 'package:design_system/presentation/widgets/components/path_list_tile.dart';
import 'package:design_system/presentation/widgets/pagination/dor_paginated_page.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_compass/generated/l10n.dart';
import 'package:f_compass/presentation/page/select_paths/cubit/select_paths_cubit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:provider/provider.dart';

class SelectPathsBottomSheet extends HookWidget {
  const SelectPathsBottomSheet({required this.onPathSelected, super.key});

  final AsyncValueSetter<UserPath> onPathSelected;

  @override
  Widget build(BuildContext context) {
    final SelectPathsCubit cubit = useBloc<SelectPathsCubit>();

    final ValueNotifier<UserPath?> selectedPath = useState<UserPath?>(null);
    final ValueNotifier<bool> isLoading = useState<bool>(false);

    final LanguageProvider languageProvider = context.read<LanguageProvider>();

    final FCompassStrings strings = FCompassStrings.of(context);

    return DorBottomSheet(
      title: strings.select_paths_bottom_sheet_title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: RadioGroup<UserPath>(
              groupValue: selectedPath.value,
              onChanged: (UserPath? value) {
                if (value != null) {
                  selectedPath.value = value;
                }
              },
              child: DorPaginatedPage<SelectPathsCubit, UserPath>(
                displayItemsCounter: true,
                separatorHeight: context.spacing.xs,
                listPadding: EdgeInsetsDirectional.only(
                  top: context.spacing.sm,
                  start: context.spacing.sm,
                  end: context.spacing.sm,
                  bottom: context.spacing.xxl + context.spacing.s,
                ),
                blocFactory: () => cubit,
                itemBuilder: (BuildContext context, List<UserPath> paths, int index) {
                  final UserPath path = paths[index];
                  final DateTime currentPathDate = path.date.startOfDay;
                  final DateTime? previousPathDate = index > 0 ? paths[index - 1].date.startOfDay : null;
                  final bool shouldShowDateHeader = currentPathDate.shouldShowDateHeaderComparedTo(
                    previousPathDate,
                    languageProvider.language,
                  );

                  return DayLabel(
                    shouldShowDateHeader: shouldShowDateHeader,
                    currentNoteDate: currentPathDate,
                    locale: languageProvider.language,
                    child: _SelectablePathTile(
                      path: path,
                      checked: selectedPath.value == path,
                      enabled: !isLoading.value,
                      onTap: () => selectedPath.value = path,
                    ),
                  );
                },
                // This should never be shown - paths are expected to be present at this stage
                emptyBuilder: (BuildContext context) => const SizedBox.shrink(),
                fullPageLoadingBuilder: (BuildContext context) => const DorLoader(),
                listItemLoadingBuilder: (BuildContext context) => const DorLoader(),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: context.colors.neutral.shade0.withValues(alpha: 0.16),
                  width: 1,
                ),
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: context.spacing.sm, vertical: context.spacing.s),
            child: DorButton.elevated(
              text: strings.select_paths_bottom_sheet_button,
              enabled: selectedPath.value != null,
              isLoading: isLoading.value,
              onPressed: () async {
                isLoading.value = true;
                await onPathSelected(selectedPath.value!);
                isLoading.value = false;
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectablePathTile extends StatelessWidget {
  const _SelectablePathTile({
    required this.checked,
    required this.enabled,
    required this.path,
    required this.onTap,
  });

  final UserPath path;
  final VoidCallback onTap;
  final bool enabled;
  final bool checked;

  @override
  Widget build(BuildContext context) => PathListTile(
    title: path.title,
    onTap: onTap,
    status: path.status,
    enabled: enabled,
    checked: checked,
    trailing: DorRadio<UserPath>(
      value: path,
      enabled: enabled,
    ),
  );
}
