import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/domain/enums/goal.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_user/domain/model/compass_config.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:f_profile/presentation/page/goal/cubit/change_goal_presentation_event.dart';
import 'package:f_profile/presentation/page/goal/cubit/change_goal_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangeGoalCubit extends DorCubit<ChangeGoalState>
    with BlocPresentationMixin<ChangeGoalState, ChangeGoalPresentationEvent> {
  final UserService _userService;

  ChangeGoalCubit(this._userService) : super(const ChangeGoalStateInitial());

  Future<void> init() async {
    emit(const ChangeGoalStateInitial());
    final Either<HttpError, CompassConfig> result = await _userService.getCompassConfig();

    result.fold(
      (HttpError error) => emit(const ChangeGoalStateError()),

      (CompassConfig config) {
        emit(
          ChangeGoalStateLoaded(
            currentGoal: config.goal,
            selectedGoal: config.goal,
          ),
        );
      },
    );
  }

  void selectGoal(Goal goal) {
    final ChangeGoalState currentState = state;
    if (currentState is ChangeGoalStateLoaded) {
      emit(currentState.copyWith(selectedGoal: goal));
    }
  }

  Future<void> saveGoal() async {
    final ChangeGoalState currentState = state;
    if (currentState is! ChangeGoalStateLoaded) {
      return;
    }

    // Don't save if the goal hasn't changed
    if (currentState.selectedGoal == currentState.currentGoal) {
      return;
    }

    emit(
      ChangeGoalStateLoading(
        currentGoal: currentState.currentGoal,
        selectedGoal: currentState.selectedGoal,
      ),
    );

    // Get the current compass personality to send with the goal
    final Either<HttpError, CompassConfig> configResult = await _userService.getCompassConfig();

    await configResult.fold(
      (HttpError error) async {
        emitPresentation(const ChangeGoalError());
        emit(currentState);
      },
      (CompassConfig config) async {
        final Either<HttpError, void> result = await _userService.updateCompassConfig(
          currentState.selectedGoal,
          config.compassPersonality,
        );

        result.fold(
          (HttpError error) {
            emitPresentation(const ChangeGoalError());
            emit(currentState);
          },
          (void _) {
            emit(
              ChangeGoalStateLoaded(
                currentGoal: currentState.selectedGoal,
                selectedGoal: currentState.selectedGoal,
              ),
            );
            emitPresentation(const ChangeGoalSuccess());
          },
        );
      },
    );
  }
}
