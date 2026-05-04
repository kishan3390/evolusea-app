import 'package:equatable/equatable.dart';
import 'package:d_compass/domain/model/chat_quota.dart';

class ChatQuotaWrapper extends Equatable {
  final ChatQuota create;

  const ChatQuotaWrapper({required this.create});

  @override
  List<Object> get props => <Object>[create];
}
