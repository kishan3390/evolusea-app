import 'package:core/domain/enums/compass_personality.dart';
import 'package:core/domain/enums/goal.dart';
import 'package:equatable/equatable.dart';

class CompassConfig extends Equatable {
  final Goal goal;
  final CompassPersonality compassPersonality;

  const CompassConfig({
    required this.goal,
    required this.compassPersonality,
  });

  @override
  List<Object?> get props => <Object?>[goal, compassPersonality];
}
