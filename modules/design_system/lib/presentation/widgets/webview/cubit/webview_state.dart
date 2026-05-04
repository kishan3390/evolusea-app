import 'package:equatable/equatable.dart';

sealed class WebViewState extends Equatable {
  const WebViewState();

  const factory WebViewState.loading() = WebViewStateLoading;

  const factory WebViewState.loaded() = WebViewStateLoaded;

  const factory WebViewState.error(Object? error) = WebViewStateError;

  @override
  List<Object?> get props => const <Object>[];
}

class WebViewStateLoading extends WebViewState {
  const WebViewStateLoading();
}

class WebViewStateLoaded extends WebViewState {
  const WebViewStateLoaded();
}

class WebViewStateError extends WebViewState {
  final Object? error;

  const WebViewStateError(this.error);

  @override
  List<Object?> get props => <Object?>[error];
}
