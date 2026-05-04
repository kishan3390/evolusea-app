import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';

class FeatureFlagsView extends StatelessWidget {
  final Map<String, bool>? featureFlags;
  final void Function(String, bool) onFeatureFlagValueChanged;

  const FeatureFlagsView({
    required this.featureFlags,
    required this.onFeatureFlagValueChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.all(context.spacing.m),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                'Feature flags',
                style: context.typography.bodyMedium,
              ),
            ),
          ],
        ),
        SizedBox(height: context.spacing.m),
        if (featureFlags != null)
          Expanded(
            child: ListView.builder(
              itemCount: featureFlags!.length,
              itemBuilder: (BuildContext context, int index) {
                final String key = featureFlags!.keys.elementAt(index);

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      key,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    ),
                    Checkbox(
                      value: featureFlags!.values.elementAt(index),
                      onChanged: (bool? newValue) => onFeatureFlagValueChanged(
                        key,
                        newValue!,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
      ],
    ),
  );
}
