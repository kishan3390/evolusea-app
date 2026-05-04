import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/domain/pagination/model/dor_paginated_list_page.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_quotes/data/service/pagination/quotes_pagination_loader.dart';
import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:d_quotes/domain/service/quote_service.dart';
import 'package:fimber_io/fimber_io.dart';
import 'package:injectable/injectable.dart';

const int _defaultPerPage = 10;

@singleton
class QuotesPaginationService implements QuotesPaginationLoader {
  final QuoteService _quoteService;

  QuotesPaginationService(this._quoteService);

  List<DailyQuote> _quotes = <DailyQuote>[];
  int _maxPage = 0;

  @override
  String get initialPageId => 1.toString();

  @override
  Future<DorPaginatedListPage<DailyQuote>> loadNextPage(String pageId) async {
    try {
      final int index = int.parse(pageId);
      final Either<HttpError, DorPaginatedList<DailyQuote>> quotesResponse = await _quoteService.getQuotes(
        page: index,
        perPage: _defaultPerPage,
      );

      quotesResponse.fold(
        (HttpError error) => error,
        (DorPaginatedList<DailyQuote> quotes) {
          _maxPage = quotes.totalPages;
          _quotes = List<DailyQuote>.from(quotes.items, growable: false);
        },
      );

      return _generatePage(index);
    } catch (e) {
      Fimber.e('Error during loading quotes', ex: e);
      rethrow;
    }
  }

  DorPaginatedListPage<DailyQuote> _generatePage(int page) => DorPaginatedListPage<DailyQuote>(
    pageId: page.toString(),
    items: _quotes,
    nextPageId: page == _maxPage ? null : (page + 1).toString(),
  );
}
