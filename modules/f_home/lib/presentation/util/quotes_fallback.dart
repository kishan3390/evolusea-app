import 'package:f_home/generated/l10n.dart';

extension QuotesFallback on FHomeStrings {
  String getQuotesFallbackText() => <String>[
    home_quote_fallback_one,
    home_quote_fallback_two,
    home_quote_fallback_three,
    home_quote_fallback_four,
    home_quote_fallback_five,
  ][DateTime.now().day % 5];
}
