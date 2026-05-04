import 'package:d_compass/domain/model/chat_start_options.dart';
import 'package:equatable/equatable.dart';

sealed class SelectTopicState extends Equatable {
  const SelectTopicState();

  @override
  List<Object?> get props => <Object?>[];
}

class SelectTopicStateLoaded extends SelectTopicState {
  final ChatStartOptions options;
  final bool isLoading;

  const SelectTopicStateLoaded({
    required this.options,
    this.isLoading = false,
  });

  @override
  List<Object> get props => <Object>[options, isLoading];
}

class SelectTopicStateError extends SelectTopicState {
  const SelectTopicStateError();
}

class SelectTopicStateLoading extends SelectTopicState {
  const SelectTopicStateLoading();
}
