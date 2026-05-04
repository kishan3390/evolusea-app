import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:webview_flutter/webview_flutter.dart';

WebViewController useWebViewController() => use(
      const _WebViewControllerHook(),
    );

class _WebViewControllerHook extends Hook<WebViewController> {
  const _WebViewControllerHook();

  @override
  HookState<WebViewController, Hook<WebViewController>> createState() => _WebViewControllerHookState();
}

class _WebViewControllerHookState extends HookState<WebViewController, _WebViewControllerHook> {
  late final WebViewController controller;

  @override
  Future<void> initHook() async {
    controller = WebViewController();
    await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
  }

  @override
  WebViewController build(BuildContext context) => controller;

  @override
  Future<void> dispose() => Future.wait(<Future<void>>[
        controller.clearLocalStorage(),
      ]);
}
