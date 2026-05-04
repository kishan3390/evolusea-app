import 'package:bloc_test/bloc_test.dart';
import 'package:core/domain/env/model/envs.dart';
import 'package:core/domain/general/service/clipboard_service.dart';
import 'package:core/domain/general/service/general_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/generic_error.dart';
import 'package:design_system/presentation/widgets/webview/cubit/webview_cubit.dart';
import 'package:design_system/presentation/widgets/webview/cubit/webview_presentation_event.dart';
import 'package:design_system/presentation/widgets/webview/cubit/webview_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'webview_cubit_test.mocks.dart';

@GenerateMocks(<Type>[
  GeneralService,
  ClipboardService,
  Envs,
  WebViewController,
])
void main() {
  late GeneralService generalService;
  late ClipboardService clipboardService;
  late Envs envs;
  late MockWebViewController mockWebViewController;
  late WebViewCubit cubit;

  const String url = 'https://droidsonroids.pl';

  setUp(() {
    generalService = MockGeneralService();
    clipboardService = MockClipboardService();
    envs = MockEnvs();
    mockWebViewController = MockWebViewController();

    cubit = WebViewCubit(
      generalService,
      clipboardService,
      envs,
    );

    when(envs.allowedDomains).thenReturn(<String>[url]);
  });

  test('initial state is WebViewState.loading', () {
    expect(cubit.state, equals(const WebViewState.loading()));
  });

  group('loadRequest', () {
    blocTest<WebViewCubit, WebViewState>(
      'emits [WebViewState.loading, WebViewState.error] when loadRequest fails',
      build: () => cubit,
      setUp: () {
        when(mockWebViewController.setNavigationDelegate(any)).thenThrow(Exception());
        when(clipboardService.setData(url)).thenAnswer((_) async => const Success<GenericError, void>(null));
      },
      act: (_) => cubit.loadRequest(mockWebViewController, url),
      expect: () => <WebViewState>[
        const WebViewState.loading(),
        const WebViewState.error(WebViewNotAvailableException()),
        const WebViewState.loading(),
        const WebViewState.error(WebBrowserNotAvailableException()),
      ],
      verify: (_) {
        verify(clipboardService.setData(url)).called(1);
      },
    );
  });

  group('launchAsUrl', () {
    test('emits WebViewState.loading state and WebViewGoBackToPreviousPage when succeeds', () {
      when(generalService.launchUrlInExternalBrowser(url: url)).thenAnswer((_) async => true);

      expect(cubit.stream, emits(const WebViewState.loading()));
      expect(cubit.presentation, emits(isA<WebViewGoBackToPreviousPage>()));

      cubit.launchAsUrl(url);
    });

    blocTest<WebViewCubit, WebViewState>(
      'emits [WebViewState.loading, WebViewState.error] when exception is thrown',
      build: () => cubit,
      setUp: () {
        when(generalService.launchUrlInExternalBrowser(url: url)).thenAnswer((_) => throw Exception());
        when(clipboardService.setData(url)).thenAnswer((_) async => const Success<GenericError, void>(null));
      },
      act: (_) async {
        await cubit.launchAsUrl(url);
      },
      expect: () => <WebViewState>[
        const WebViewState.loading(),
        const WebViewState.error(WebBrowserNotAvailableException()),
      ],
      verify: (_) {
        verify(clipboardService.setData(url)).called(1);
      },
    );

    blocTest<WebViewCubit, WebViewState>(
      'emits [WebViewState.loading, WebViewState.error] when launchAsUrl fails',
      build: () => cubit,
      setUp: () {
        when(generalService.launchUrlInExternalBrowser(url: url)).thenAnswer((_) async => false);
        when(clipboardService.setData(url)).thenAnswer((_) async => const Success<GenericError, void>(null));
      },
      act: (_) async {
        await cubit.launchAsUrl(url);
      },
      expect: () => <WebViewState>[
        const WebViewState.loading(),
        const WebViewState.error(WebBrowserNotAvailableException()),
      ],
      verify: (_) {
        verify(clipboardService.setData(url)).called(1);
      },
    );
  });
}
