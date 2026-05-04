// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotes_paginated_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuotesPaginatedListDto _$QuotesPaginatedListDtoFromJson(
  Map<String, dynamic> json,
) => QuotesPaginatedListDto(
  totalPages: (json['totalPages'] as num).toInt(),
  totalItems: (json['totalItems'] as num).toInt(),
  hasMore: json['hasMore'] as bool,
  items: (json['items'] as List<dynamic>)
      .map((e) => DailyQuoteDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);
