import 'package:core/domain/models/quota.dart';

class ChatQuota extends Quota {
  final int? limit;
  final int? remaining;

  const ChatQuota({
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
