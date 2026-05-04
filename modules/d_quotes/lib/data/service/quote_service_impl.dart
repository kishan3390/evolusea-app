import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/extension/dio_error_extension.dart';
import 'package:core/utils/extensions/refresh_stream_mixin.dart';
import 'package:d_quotes/data/data_source/quotes_api_data_source.dart';
import 'package:d_quotes/data/model/daily_quote_dto.dart';
import 'package:d_quotes/data/model/quote_quota_wrapper_dto.dart';
import 'package:d_quotes/data/model/quotes_paginated_list_dto.dart';
import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:d_quotes/domain/model/quote_quota_wrapper.dart';
import 'package:d_quotes/domain/service/quote_service.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: QuoteService)
class QuoteServiceImpl with RefreshStreamMixin<DailyQuote> implements QuoteService {
  final QuotesApiDataSource _quotesApiDataSource;

  QuoteServiceImpl(this._quotesApiDataSource);

  @override
  Future<Either<HttpError, DailyQuote>> getDailyQuote() async {
    try {
      final DailyQuoteDto quoteDto = await _quotesApiDataSource.getDailyQuote(DateTime.now().toIso8601String());
      notifyRefreshStream(quoteDto.toDomain());
      return Success<HttpError, DailyQuote>(quoteDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, DailyQuote>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, DorPaginatedList<DailyQuote>>> getQuotes({
    required int page,
    required int perPage,
  }) async {
    try {
      final QuotesPaginatedListDto quotesPaginatedListDto = await _quotesApiDataSource.getQuotes(page, perPage);
      return Success<HttpError, DorPaginatedList<DailyQuote>>(quotesPaginatedListDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, DorPaginatedList<DailyQuote>>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, QuoteQuotaWrapper>> getQuoteQuota() async {
    try {
      final QuoteQuotaWrapperDto quoteQuotaWrapperDto = await _quotesApiDataSource.getQuoteQuota();
      return Success<HttpError, QuoteQuotaWrapper>(quoteQuotaWrapperDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, QuoteQuotaWrapper>(e.handleException);
    }
  }
}
