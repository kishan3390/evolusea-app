import 'package:d_quotes/data/model/daily_quote_dto.dart';
import 'package:d_quotes/data/model/quote_quota_wrapper_dto.dart';
import 'package:d_quotes/data/model/quotes_paginated_list_dto.dart';
import 'package:d_quotes/data/quotes_api_routes.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'quotes_api_data_source.g.dart';

@injectable
@RestApi()
abstract class QuotesApiDataSource {
  @factoryMethod
  factory QuotesApiDataSource(Dio dio) = _QuotesApiDataSource;

  @GET(QuotesApiRoutes.dailyQuote)
  Future<DailyQuoteDto> getDailyQuote(@Path('date') String date);

  @GET(QuotesApiRoutes.quotes)
  Future<QuotesPaginatedListDto> getQuotes(
    @Query('page') int page,
    @Query('perPage') int perPage,
  );

  @GET(QuotesApiRoutes.getQuoteQuota)
  Future<QuoteQuotaWrapperDto> getQuoteQuota();
}
