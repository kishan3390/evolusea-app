import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:d_quotes/domain/model/daily_quote.dart';

abstract class QuotesPaginationLoader implements DorPaginatedListLoader<DailyQuote> {}
