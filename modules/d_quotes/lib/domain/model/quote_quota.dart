import 'package:core/domain/models/quota.dart';

class QuoteQuota extends Quota {
  final QuoteQuotaRange range;

  const QuoteQuota({
    required super.isAllowed,
    required this.range,
  });

  @override
  List<Object> get props => <Object>[
    isAllowed,
    range,
  ];
}

enum QuoteQuotaRange {
  today,
  all;

  factory QuoteQuotaRange.fromString(String range) => switch (range) {
    'today' => today,
    'all' => all,
    _ => throw Exception('Invalid quote quota range: $range'),
  };
}
