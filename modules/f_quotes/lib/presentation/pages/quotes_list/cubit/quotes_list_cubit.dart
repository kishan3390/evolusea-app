import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:d_quotes/data/service/pagination/quotes_pagination_service.dart';
import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class QuotesListCubit extends DorPaginatedPageBloc<DailyQuote> {
  final QuotesPaginationService _paginationService;

  QuotesListCubit(
    this._paginationService,
  ) : super();

  @override
  DorPaginatedListLoader<DailyQuote> get listLoader => _paginationService;
}
