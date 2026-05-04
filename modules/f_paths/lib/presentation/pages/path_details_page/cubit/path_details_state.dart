import 'package:d_paths/domain/models/user_path.dart';
import 'package:equatable/equatable.dart';

sealed class PathDetailsState extends Equatable {
  const PathDetailsState();

  @override
  List<Object?> get props => <Object?>[];
}

class PathDetailsStateLoading extends PathDetailsState {
  const PathDetailsStateLoading();
}

class PathDetailsStateError extends PathDetailsState {
  const PathDetailsStateError();
}

class PathDetailsStateLoaded extends PathDetailsState {
  final UserPath path;
  final bool isLoading;

  const PathDetailsStateLoaded({required this.path, required this.isLoading}) : super();

  @override
  List<Object?> get props => <Object?>[path, isLoading];
}
