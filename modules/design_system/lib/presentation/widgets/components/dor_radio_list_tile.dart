// ignore_for_file: always_specify_types

import 'package:design_system/presentation/widgets/components/dor_radio.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

class DorRadioListTile<T> extends StatelessWidget {
  const DorRadioListTile({
    required this.value,
    required this.onSelected,
    required this.text,
  });

  final T value;
  final String text;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(context.designSystem.radiusM),
    onTap: onSelected,
    child: Row(
      children: <Widget>[
        DorRadio<T>(
          value: value,
        ),
        Expanded(
          child: Text(
            text,
            style: context.typography.labelLarge,
          ),
        ),
      ],
    ),
  );
}
