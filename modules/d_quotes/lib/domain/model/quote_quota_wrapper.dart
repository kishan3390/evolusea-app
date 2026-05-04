import 'package:equatable/equatable.dart';
import 'package:d_quotes/domain/model/quote_quota.dart';

class QuoteQuotaWrapper extends Equatable {
  final QuoteQuota read;

  const QuoteQuotaWrapper({required this.read});

  @override
  List<Object> get props => <Object>[read];
}
