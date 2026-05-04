import 'package:d_quotes/data/model/quote_quota_dto.dart';
import 'package:d_quotes/domain/model/quote_quota_wrapper.dart';
import 'package:json_annotation/json_annotation.dart';

part 'quote_quota_wrapper_dto.g.dart';

@JsonSerializable()
class QuoteQuotaWrapperDto {
  final QuoteQuotaDto read;

  const QuoteQuotaWrapperDto({required this.read});

  factory QuoteQuotaWrapperDto.fromJson(Map<String, dynamic> json) => _$QuoteQuotaWrapperDtoFromJson(json);
  Map<String, dynamic> toJson() => _$QuoteQuotaWrapperDtoToJson(this);
}

extension QuoteQuotaWrapperDtoMapper on QuoteQuotaWrapperDto {
  QuoteQuotaWrapper toDomain() => QuoteQuotaWrapper(read: read.toDomain());
}
