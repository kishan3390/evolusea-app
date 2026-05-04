import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:d_compass/domain/model/intention.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_rounded_container.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_compass/generated/l10n.dart';
import 'package:f_compass/presentation/model/intention_extensions.dart';
import 'package:f_compass/presentation/widgets/intention_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class SelectIntentionPage extends HookWidget {
  const SelectIntentionPage({required this.onGoToSelectTopic, super.key});

  final void Function(BuildContext context, Intention intention) onGoToSelectTopic;

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<Intention> selectedIntention = useState<Intention>(Intention.balance);

    return Scaffold(
      backgroundColor: context.colors.primary.shade50,
      appBar: DorTopAppBar(
        title: FCompassStrings.of(context).select_intention_top_app_bar_title,
        trailingIcon: DorTopAppBarTrailingIcon(
          iconName: Assets.images.svg.icons.close,
          onTap: () => Navigator.of(context).popUntil((Route<dynamic> route) => route.isFirst),
          semanticsLabel: DesignSystemStrings.of(context).dor_top_app_bar_close_icon_label,
        ),
        isDark: true,
      ),
      body: DorRoundedContainer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Semantics(
                      header: true,
                      child: Text(
                        FCompassStrings.current.select_intention_page_header,
                        style: context.typography.titleLarge.colored(context.colors.neutral.shade0),
                      ),
                    ),
                    SizedBox(height: context.spacing.s),
                    Text(
                      FCompassStrings.current.select_intention_page_description,
                      style: context.typography.bodyLarge.colored(context.colors.neutral.shade20),
                    ),
                    SizedBox(height: context.spacing.m),
                    RadioGroup<Intention>(
                      groupValue: selectedIntention.value,
                      onChanged: (Intention? value) {
                        if (value != null) {
                          selectedIntention.value = value;
                        }
                      },
                      child: Column(
                        spacing: context.spacing.xs,
                        children: Intention.values
                            .map(
                              (Intention intention) => IntentionListTile(
                                item: intention.toUiModel(),
                                onTap: () => selectedIntention.value = intention,
                              ),
                            )
                            .toList(growable: false),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SafeArea(
              top: false,
              left: false,
              right: false,
              child: SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: context.spacing.s),
                  child: DorButton.filled(
                    text: FCompassStrings.current.select_intention_continue_button_text,
                    onPressed: () {
                      onGoToSelectTopic(context, selectedIntention.value);
                      getIt<AnalyticsService>().logEvent(
                        event: AnalyticsEventTypes.compassIntentionSelected,
                        parameters: <String, Object>{
                          AnalyticsEventParameterKeys.intention: selectedIntention.value.toAnalyticsEventValue(),
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
