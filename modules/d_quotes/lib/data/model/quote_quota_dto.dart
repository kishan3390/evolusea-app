import 'package:core/domain/models/quota.dart';
import 'package:d_quotes/domain/model/quote_quota.dart';
import 'package:json_annotation/json_annotation.dart';

part 'quote_quota_dto.g.dart';

@JsonSerializable()
class QuoteQuotaDto extends Quota {
  final String range;

  const QuoteQuotaDto({required super.isAllowed, required this.range});

  factory QuoteQuotaDto.fromJson(Map<String, dynamic> json) => _$QuoteQuotaDtoFromJson(json);
  Map<String, dynamic> toJson() => _$QuoteQuotaDtoToJson(this);

  @override
  List<Object> get props => <Object>[isAllowed, range];
}

extension QuoteQuotaDtoMapper on QuoteQuotaDto {
  QuoteQuota toDomain() => QuoteQuota(
    isAllowed: isAllowed,
    range: QuoteQuotaRange.fromString(range),
  );
}
