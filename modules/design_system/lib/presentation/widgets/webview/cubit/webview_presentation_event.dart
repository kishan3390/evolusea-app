import 'package:equatable/equatable.dart';

sealed class WebViewPresentationEvent extends Equatable {
  const WebViewPresentationEvent();

  @override
  List<Object> get props => <Object>[];
}

class WebViewGoBackToPreviousPage extends WebViewPresentationEvent {
  const WebViewGoBackToPreviousPage();
}
