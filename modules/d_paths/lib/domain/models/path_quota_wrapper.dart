import 'package:equatable/equatable.dart';
import 'package:d_paths/domain/models/path_quota.dart';

class PathQuotaWrapper extends Equatable {
  final PathQuota create;

  const PathQuotaWrapper({required this.create});

  @override
  List<Object> get props => <Object>[create];
}
