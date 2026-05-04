import 'package:equatable/equatable.dart';

sealed class ProfilePresentationEvent extends Equatable {
  const ProfilePresentationEvent();
}

class ProfileLoggedOut extends ProfilePresentationEvent {
  final bool isSuccessful;

  const ProfileLoggedOut({required this.isSuccessful});

  @override
  List<Object> get props => <Object>[isSuccessful];
}

class ProfileOpenStoreError extends ProfilePresentationEvent {
  const ProfileOpenStoreError();

  @override
  List<Object> get props => <Object>[];
}
