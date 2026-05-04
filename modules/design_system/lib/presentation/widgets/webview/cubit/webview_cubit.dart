import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/env/model/envs.dart';
import 'package:core/domain/general/service/clipboard_service.dart';
import 'package:core/domain/general/service/general_service.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:design_system/presentation/widgets/webview/cubit/webview_presentation_event.dart';
import 'package:design_system/presentation/widgets/webview/cubit/webview_state.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebBrowserNotAvailableException implements Exception {
  const WebBrowserNotAvailableException();
}

class WebViewNotAvailableException implements Exception {
  const WebViewNotAvailableException();
}

@injectable
class WebViewCubit extends DorCubit<WebViewState> with BlocPresentationMixin<WebViewState, WebViewPresentationEvent> {
  final GeneralService _generalService;
  final ClipboardService _clipboardService;
  final Envs _envs;

  WebViewCubit(
    this._generalService,
    this._clipboardService,
    this._envs,
  ) : super(const WebViewState.loading());

  Future<void> loadRequest(WebViewController controller, String url) async {
    emit(const WebViewState.loading());
    try {
      await controller.setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => emit(const WebViewState.loading()),
          onPageFinished: (_) => emit(const WebViewState.loaded()),
          onWebResourceError: (WebResourceError e) => emit(WebViewState.error(e)),
          onNavigationRequest: (NavigationRequest request) {
            if (_envs.allowedDomains.any((String domain) => request.url.startsWith(domain))) {
              return NavigationDecision.navigate;
            }
            getIt<GenericErrorHandler>().silentlyReportError(
              Exception(
                'WebViewCubit prevented navigation to "${request.url}" because it is not in the allowed domains list.',
              ),
              StackTrace.current,
            );
            return NavigationDecision.prevent;
          },
        ),
      );
      await controller.loadRequest(Uri.parse(url));
    } catch (e, st) {
      Fimber.w('WebView loading failed', ex: e, stacktrace: st);
      emit(const WebViewState.error(WebViewNotAvailableException()));
      await launchAsUrl(url);
    }
  }

  @visibleForTesting
  Future<void> launchAsUrl(String url) async {
    emit(const WebViewState.loading());

    try {
      final bool successLaunch = await _generalService.launchUrlInExternalBrowser(url: url);
      if (successLaunch) {
        emitPresentation(const WebViewGoBackToPreviousPage());
      } else {
        await _handleWebBrowserNotAvailable(url);
      }
    } catch (e, st) {
      Fimber.e('Error launching url: $url in external browser', ex: e, stacktrace: st);
      await _handleWebBrowserNotAvailable(url);
    }
  }

  Future<void> _handleWebBrowserNotAvailable(String url) async {
    await _clipboardService.setData(url);
    emit(const WebViewState.error(WebBrowserNotAvailableException()));
  }
}
