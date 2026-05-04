import 'package:equatable/equatable.dart';

sealed class ChangePasswordState extends Equatable {
  const ChangePasswordState();

  @override
  List<Object> get props => <Object>[];
}

final class ChangePasswordStateInitial extends ChangePasswordState {
  const ChangePasswordStateInitial();
}

final class ChangePasswordStateLoading extends ChangePasswordState {
  const ChangePasswordStateLoading();
}
