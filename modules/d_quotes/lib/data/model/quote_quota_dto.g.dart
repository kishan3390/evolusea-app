// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quote_quota_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuoteQuotaDto _$QuoteQuotaDtoFromJson(Map<String, dynamic> json) =>
    QuoteQuotaDto(
      isAllowed: json['isAllowed'] as bool,
      range: json['range'] as String,
    );

Map<String, dynamic> _$QuoteQuotaDtoToJson(QuoteQuotaDto instance) =>
    <String, dynamic>{'isAllowed': instance.isAllowed, 'range': instance.range};
