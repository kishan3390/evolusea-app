import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:d_quotes/data/model/daily_quote_dto.dart';
import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:json_annotation/json_annotation.dart';

part 'quotes_paginated_list_dto.g.dart';

@JsonSerializable(createToJson: false)
class QuotesPaginatedListDto {
  final int totalPages;
  final int totalItems;
  final bool hasMore;
  final List<DailyQuoteDto> items;

  const QuotesPaginatedListDto({
    required this.totalPages,
    required this.totalItems,
    required this.hasMore,
    required this.items,
  });

  factory QuotesPaginatedListDto.fromJson(Map<String, dynamic> json) => _$QuotesPaginatedListDtoFromJson(json);
}

extension QuotesPaginatedListDtoMapper on QuotesPaginatedListDto {
  DorPaginatedList<DailyQuote> toDomain() => DorPaginatedList<DailyQuote>(
    totalPages: totalPages,
    totalItems: totalItems,
    hasMore: hasMore,
    items: items.map((DailyQuoteDto quoteDto) => quoteDto.toDomain()).toList(),
  );
}
