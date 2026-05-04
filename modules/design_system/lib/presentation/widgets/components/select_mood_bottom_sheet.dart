import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/components/dor_icon_radio_list_tile.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/presentation/widgets/components/dor_divider.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/utils/mood_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

import 'package:core/domain/enums/mood.dart';

class SelectMoodBottomSheet extends HookWidget {
  const SelectMoodBottomSheet(
    this.currentvalue,
  );

  final Mood? currentvalue;

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<Mood?> mood = useState<Mood?>(currentvalue);

    return DorBottomSheet(
      title: DesignSystemStrings.of(context).mood_bottom_sheet_title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            height: context.spacing.sm,
          ),
          Flexible(
            child: RadioGroup<Mood>(
              groupValue: mood.value,
              onChanged: (Mood? value) => mood.value = value,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
                shrinkWrap: true,
                separatorBuilder: (BuildContext context, int index) => SizedBox(height: context.spacing.xs),
                itemCount: Mood.values.length,
                itemBuilder: (BuildContext context, int index) => DorRadioIconListTile<Mood>(
                  isAlternativeVersion: true,
                  icon: Mood.values[index].icon,
                  title: Mood.values[index].toString(),
                  onTap: () => mood.value = Mood.values[index],
                  value: Mood.values[index],
                ),
              ),
            ),
          ),
          SizedBox(
            height: context.spacing.sm,
          ),
          const DorDivider(),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.spacing.sm,
              vertical: context.spacing.s,
            ),
            child: DorButton.filled(
              text: DesignSystemStrings.of(context).mood_bottom_sheet_button_label,
              onPressed: mood.value != null ? () => context.pop(mood.value) : null,
            ),
          ),
        ],
      ),
    );
  }
}
