import 'package:core/domain/models/quota.dart';

class PathQuota extends Quota {
  final int? limit;
  final int? remaining;

  const PathQuota({
    required super.isAllowed,
    required this.limit,
    required this.remaining,
  });

  @override
  List<Object?> get props => <Object?>[
    isAllowed,
    limit,
    remaining,
  ];
}
