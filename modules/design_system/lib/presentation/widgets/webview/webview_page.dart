import 'package:core/utils/extensions/offline_error_checker_extension.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/hooks/webview_controller_hook.dart';
import 'package:design_system/generated/l10n.dart';
import 'package:design_system/presentation/widgets/components/dor_error_box.dart';
import 'package:design_system/presentation/widgets/components/dor_loading_box.dart';
import 'package:design_system/presentation/widgets/components/dor_scaffold.dart';
import 'package:design_system/presentation/widgets/components/dor_top_app_bar.dart';
import 'package:design_system/presentation/widgets/webview/cubit/webview_cubit.dart';
import 'package:design_system/presentation/widgets/webview/cubit/webview_presentation_event.dart';
import 'package:design_system/presentation/widgets/webview/cubit/webview_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooked_bloc/hooked_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewPage extends HookWidget {
  final String? title;
  final String url;

  const WebViewPage({required this.url, super.key, this.title});

  @override
  Widget build(BuildContext context) {
    final WebViewController controller = useWebViewController();
    final DesignSystemStrings strings = DesignSystemStrings.of(context);

    final WebViewCubit cubit = useBloc<WebViewCubit>();
    final WebViewState state = useBlocBuilder(cubit);

    useOnStreamChange(
      cubit.presentation,
      onData: (WebViewPresentationEvent event) => _listener(cubit, event, context),
    );

    useOnce(() => cubit.loadRequest(controller, url));

    return DorScaffold(
      showAppBar: true,
      appBar: title != null
          ? DorTopAppBar(
              hasBackArrow: true,
              title: title,
              onBackArrowPressed: () => Navigator.of(context).pop(),
            )
          : null,
      body: switch (state) {
        WebViewStateLoading() => const DorLoadingBox(),
        WebViewStateLoaded() => WebViewWidget(controller: controller),
        WebViewStateError(error: final Object? error) => DorErrorBox(
          onRetryPressed: () => cubit.loadRequest(controller, url),
          title: _getTitle(error, strings),
        ),
      },
    );
  }

  String _getTitle(Object? error, DesignSystemStrings strings) {
    if (error.isOfflineError) {
      return strings.webview_page_no_internet_connection_message;
    } else if (error is WebViewNotAvailableException) {
      return strings.webview_page_webview_unavailable_message;
    } else if (error is WebBrowserNotAvailableException) {
      return strings.webview_page_failed_to_load_website_message(url);
    } else {
      return strings.webview_page_error_message;
    }
  }

  void _listener(WebViewCubit cubit, WebViewPresentationEvent event, BuildContext context) => switch (event) {
    WebViewGoBackToPreviousPage() => context.pop(),
  };
}
