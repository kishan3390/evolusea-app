import 'package:core/domain/enums/belief_system.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/components/dor_radio_list_tile.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:design_system/presentation/widgets/components/dor_divider.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class SelectBeliefSystemBottomSheet extends HookWidget {
  const SelectBeliefSystemBottomSheet(
    this.currentvalue,
  );

  final BeliefSystem? currentvalue;

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<BeliefSystem?> beliefSystem = useState<BeliefSystem?>(currentvalue);

    return DorBottomSheet(
      title: DesignSystemStrings.of(context).belief_system_modal_title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(
            height: context.spacing.sm,
          ),
          Flexible(
            child: RadioGroup<BeliefSystem>(
              groupValue: beliefSystem.value,
              onChanged: (BeliefSystem? value) => beliefSystem.value = value,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
                shrinkWrap: true,
                separatorBuilder: (BuildContext context, int index) => const DorDivider(),
                itemCount: BeliefSystem.values.length,
                itemBuilder: (BuildContext context, int index) => DorRadioListTile<BeliefSystem>(
                  text: BeliefSystem.values[index].toString(),
                  onSelected: () => beliefSystem.value = BeliefSystem.values[index],
                  value: BeliefSystem.values[index],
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
              vertical: context.spacing.sm,
            ),

            child: DorButton.filled(
              text: DesignSystemStrings.of(context).belief_system_modal_button_label,
              onPressed: beliefSystem.value != null
                  ? () => context.pop(beliefSystem.value)
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
