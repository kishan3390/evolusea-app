import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:json_annotation/json_annotation.dart';

part 'daily_quote_dto.g.dart';

@JsonSerializable()
class DailyQuoteDto {
  final String id;
  final String date;
  final String userProfileId;
  final String language;
  final String belief;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;

  const DailyQuoteDto({
    required this.id,
    required this.date,
    required this.userProfileId,
    required this.language,
    required this.belief,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DailyQuoteDto.fromJson(Map<String, dynamic> json) => _$DailyQuoteDtoFromJson(json);
  Map<String, dynamic> toJson() => _$DailyQuoteDtoToJson(this);
}

extension DailyQuoteDtoMapper on DailyQuoteDto {
  DailyQuote toDomain() => DailyQuote(
        id: id,
        date: date,
        userProfileId: userProfileId,
        language: language,
        belief: belief,
        content: content,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}
