import 'package:design_system/presentation/widgets/components/dor_button.dart';
import 'package:design_system/presentation/widgets/components/dor_text_field.dart';
import 'package:design_system/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class ProxyView extends HookWidget {
  final VoidCallback onProxyClear;
  final void Function(String) onProxySet;
  final String? proxy;

  const ProxyView({
    required this.onProxyClear,
    required this.onProxySet,
    required this.proxy,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final TextEditingController proxyTextField = useTextEditingController();
    final ValueNotifier<String?> currentProxy = useState(proxy);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.spacing.m),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (currentProxy.value != null) ...<Widget>[
            SizedBox(height: context.spacing.m),
            Text(
              'Current proxy: ${currentProxy.value}',
              style: context.typography.titleMedium,
            ),
          ],
          SizedBox(height: context.spacing.m),
          Text(
            'Proxy Settings',
            style: context.typography.labelMedium,
          ),
          SizedBox(height: context.spacing.s),
          DorTextField(
            hint: 'Proxy IP:PORT',
            controller: proxyTextField,
          ),
          SizedBox(height: context.spacing.s),
          DorButton.filled(
            onPressed: () => <void>{
              onProxySet(proxyTextField.text),
              currentProxy.value = proxyTextField.text,
            },
            text: 'Set Proxy',
          ),
          SizedBox(height: context.spacing.xs),
          DorButton.outlined(
            onPressed: () {
              onProxyClear();
              proxyTextField.clear();
              currentProxy.value = null;
            },
            text: 'Remove Proxy',
          ),
        ],
      ),
    );
  }
}
