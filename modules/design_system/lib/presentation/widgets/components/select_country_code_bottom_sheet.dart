import 'package:core/domain/enums/country_code.dart';
import 'package:design_system/generated/assets.gen.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_bottom_sheet.dart';
import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_divider.dart';
import 'package:design_system/presentation/widgets/components/dor_radio_list_tile.dart';
import 'package:design_system/presentation/widgets/components/dor_text_field.dart';
import 'package:design_system/style/app_typography.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class SelectCountryCodeBottomSheet extends HookWidget {
  const SelectCountryCodeBottomSheet({required this.currentCountryCode});

  final CountryCode? currentCountryCode;

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<CountryCode?> selectedCountryCode = useState(currentCountryCode);

    final ValueNotifier<String> searchQuery = useState('');

    // 2. Controller for the text field
    final TextEditingController searchController = useTextEditingController();

    // 3. Get the full list of countries (this is constant)
    const List<CountryCode> allCountries = CountryCode.values;

    // 4. Memoized hook to compute the filtered list.
    // This re-runs ONLY when searchQuery.value changes, making it efficient.
    final List<CountryCode> filteredCountries = useMemoized(() {
      final String query = searchQuery.value.trim().toLowerCase();
      if (query.isEmpty) {
        return allCountries; // Return all if search is empty
      }

      // Filter the list based on the localized country name
      return allCountries
          .where((CountryCode country) {
            // Uses your overridden toString() which accesses CoreStrings.current
            final String countryName = country.toString().toLowerCase();
            return countryName.contains(query);
          })
          .toList(growable: false);
    }, <Object?>[searchQuery.value]);

    return DorBottomSheet(
      title: DesignSystemStrings.of(context).country_code_modal_title,
      child: Column(
        children: <Widget>[
          SizedBox(height: context.spacing.m),
          Flexible(
            child: filteredCountries.isNotEmpty
                ? RadioGroup<CountryCode>(
                    groupValue: selectedCountryCode.value,
                    onChanged: (CountryCode? value) => selectedCountryCode.value = value,
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.spacing.sm,
                      ),
                      itemBuilder: (BuildContext context, int index) => DorRadioListTile<CountryCode>(
                        value: filteredCountries[index],
                        onSelected: () => selectedCountryCode.value = filteredCountries[index],
                        text: filteredCountries[index].toString(),
                      ),
                      separatorBuilder: (BuildContext context, int index) => const DorDivider(),
                      itemCount: filteredCountries.length,
                    ),
                  )
                : Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.spacing.sm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          DesignSystemStrings.of(context).country_code_modal_no_results_title,
                          style: context.typography.labelLarge,
                        ),
                        SizedBox(height: context.spacing.s),
                        Text(
                          DesignSystemStrings.of(context).country_code_modal_no_results_subtitle,
                          style: context.typography.bodyLarge.colored(
                            context.colors.neutral.shade20,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
          const DorDivider(),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.spacing.sm,
              vertical: context.spacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                DorTextField(
                  controller: searchController,
                  hint: DesignSystemStrings.of(context).country_code_modal_search_hint,
                  prefixIcon: Assets.images.svg.icons.search,
                  onChanged: (String value) => searchQuery.value = value,
                ),
                SizedBox(height: context.spacing.m),
                DorButton.filled(
                  text: DesignSystemStrings.of(context).country_code_modal_button_label,
                  onPressed: selectedCountryCode.value != null ? () => context.pop(selectedCountryCode.value) : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
