import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_loader.dart';
import 'package:flutter/material.dart';

/// A loading indicator component that follows the application's design system.
///
/// This widget displays a centered loading indicator with proper semantic labeling
/// for accessibility. It wraps [DorLoader] with a centered layout and provides
/// appropriate accessibility information for screen readers.
class DorLoadingBox extends StatelessWidget {
  const DorLoadingBox({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Semantics(
      label: DesignSystemStrings.of(context).dor_loading_box_accessibility_label,
      child: const DorLoader(),
    ),
  );
}
