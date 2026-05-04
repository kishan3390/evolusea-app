import 'package:equatable/equatable.dart';
import 'package:d_notes/domain/models/note_quota.dart';

class NoteQuotaWrapper extends Equatable {
  final NoteQuota create;

  const NoteQuotaWrapper({required this.create});

  @override
  List<Object> get props => <Object>[create];
}
