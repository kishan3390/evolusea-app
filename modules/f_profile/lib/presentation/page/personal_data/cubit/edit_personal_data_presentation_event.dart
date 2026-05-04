import 'package:equatable/equatable.dart';

sealed class EditPersonalDataPresentationEvent extends Equatable {
  const EditPersonalDataPresentationEvent();

  @override
  List<Object?> get props => <Object>[];
}

class EditPersonalDataSuccess extends EditPersonalDataPresentationEvent {
  const EditPersonalDataSuccess();
}

class EditPersonalDataError extends EditPersonalDataPresentationEvent {
  const EditPersonalDataError();
}
