// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_quotes_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyQuotesResponseDto _$DailyQuotesResponseDtoFromJson(
  Map<String, dynamic> json,
) => DailyQuotesResponseDto(
  items: (json['items'] as List<dynamic>)
      .map((e) => DailyQuoteDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);
