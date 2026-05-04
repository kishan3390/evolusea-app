import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/utils/error_handling.dart';
import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:d_quotes/domain/model/quote_quota_wrapper.dart';

abstract class QuoteService {
  Future<Either<HttpError, DailyQuote>> getDailyQuote();

  Future<Either<HttpError, DorPaginatedList<DailyQuote>>> getQuotes({
    required int page,
    required int perPage,
  });

  Future<Either<HttpError, QuoteQuotaWrapper>> getQuoteQuota();
}
