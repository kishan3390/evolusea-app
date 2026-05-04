import 'dart:async';

import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/enums/app_languages.dart';
import 'package:core/presentation/language_provider/language_provider.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_divider.dart';
import 'package:design_system/presentation/widgets/components/dor_radio.dart';
import 'package:design_system/presentation/widgets/components/dor_subpage_scaffold.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:f_authentication/generated/l10n.dart';
import 'package:f_authentication/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class LanguageSelectionPage extends HookWidget {
  const LanguageSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AnalyticsService analyticsService = getIt<AnalyticsService>();
    final LanguageProvider languageProvider = context.read<LanguageProvider>();
    final AppLanguage currentLanguage = AppLanguage.values.firstWhere(
      (AppLanguage lang) => lang.locale.languageCode == languageProvider.language.languageCode,
      orElse: () => AppLanguage.english,
    );
    final ValueNotifier<AppLanguage> language = useState<AppLanguage>(currentLanguage);

    useOnce(() {
      unawaited(analyticsService.logEvent(event: AnalyticsEventTypes.languageSelectionPageViewed));
    });
    return DorSubpageScaffold(
      scrollable: false,
      hideBackButton: true,
      title: FAuthenticationStrings.of(context).language_selection_page_title,
      subtitle: FAuthenticationStrings.of(context).language_selection_page_subtitle,
      content: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Expanded(
              child: RadioGroup<AppLanguage>(
                groupValue: language.value,
                onChanged: (AppLanguage? value) {
                  language.value = value!;
                },
                child: ListView.separated(
                  itemBuilder: (BuildContext context, int index) => _LanguageSelectionItem(
                    language: AppLanguage.values[index],
                    onSelected: () => language.value = AppLanguage.values[index],
                  ),
                  separatorBuilder: (BuildContext context, int index) => const DorDivider(),
                  itemCount: AppLanguage.values.length,
                ),
              ),
            ),
            DorButton.filled(
              onPressed: () {
                languageProvider.setLocale(language.value.locale);
                unawaited(
                  analyticsService.logEvent(
                    event: AnalyticsEventTypes.languageSelected,
                    parameters: <String, Object>{
                      AnalyticsEventParameterKeys.language: language.value.analyticsParameterValue,
                    },
                  ),
                );
                context.goNamed(FAuthenticationRoutes.landing.name);
              },
              text: FAuthenticationStrings.of(context).language_selection_page_continue_button_label,
            ),
            SizedBox(height: context.spacing.s),
          ],
        ),
      ),
    );
  }
}

class _LanguageSelectionItem extends StatelessWidget {
  const _LanguageSelectionItem({required this.language, required this.onSelected});

  final AppLanguage language;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(context.designSystem.radiusM),
    onTap: onSelected,
    child: Row(
      children: <Widget>[
        DorRadio<AppLanguage>(
          value: language,
        ),
        Text(language.name),
      ],
    ),
  );
}
