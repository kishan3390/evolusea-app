import 'package:design_system/generated/assets.gen.dart';
import 'package:f_legal/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

const double _licensePageIconSize = 100;

class LicensesPage extends HookWidget {
  const LicensesPage({super.key});

  @override
  Widget build(BuildContext context) => LicensePage(
    applicationName: FLegalStrings.of(context).licenses_page_app_name,
    applicationIcon: Assets.images.illustrations.piorun.image(excludeFromSemantics: true, height: _licensePageIconSize),
  );
}
