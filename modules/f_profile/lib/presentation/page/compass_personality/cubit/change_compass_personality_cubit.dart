import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/domain/enums/compass_personality.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_user/domain/model/compass_config.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:f_profile/presentation/page/compass_personality/cubit/change_compass_personality_presentation_event.dart';
import 'package:f_profile/presentation/page/compass_personality/cubit/change_compass_personality_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangeCompassPersonalityCubit extends DorCubit<ChangeCompassPersonalityState>
    with BlocPresentationMixin<ChangeCompassPersonalityState, ChangeCompassPersonalityPresentationEvent> {
  final UserService _userService;

  ChangeCompassPersonalityCubit(this._userService) : super(const ChangeCompassPersonalityStateInitial());

  Future<void> init() async {
    final Either<HttpError, CompassConfig> result = await _userService.getCompassConfig();

    result.fold(
      (HttpError error) {
        emit(const ChangeCompassPersonalityStateError());
      },
      (CompassConfig config) {
        emit(
          ChangeCompassPersonalityStateLoaded(
            currentPersonality: config.compassPersonality,
            selectedPersonality: config.compassPersonality,
          ),
        );
      },
    );
  }

  void selectPersonality(CompassPersonality personality) {
    final ChangeCompassPersonalityState currentState = state;
    if (currentState is ChangeCompassPersonalityStateLoaded) {
      emit(currentState.copyWith(selectedPersonality: personality));
    }
  }

  Future<void> savePersonality() async {
    final ChangeCompassPersonalityState currentState = state;
    if (currentState is! ChangeCompassPersonalityStateLoaded) {
      return;
    }

    // Don't save if the personality hasn't changed
    if (currentState.selectedPersonality == currentState.currentPersonality) {
      return;
    }

    emit(
      ChangeCompassPersonalityStateLoading(
        currentPersonality: currentState.currentPersonality,
        selectedPersonality: currentState.selectedPersonality,
      ),
    );

    // Get the current goal to send with the personality
    final Either<HttpError, CompassConfig> configResult = await _userService.getCompassConfig();

    await configResult.fold(
      (HttpError error) async {
        emitPresentation(const ChangeCompassPersonalityError());
        emit(currentState);
      },
      (CompassConfig config) async {
        final Either<HttpError, void> result = await _userService.updateCompassConfig(
          config.goal,
          currentState.selectedPersonality,
        );

        result.fold(
          (HttpError error) {
            emitPresentation(const ChangeCompassPersonalityError());
            emit(currentState);
          },
          (void _) {
            emit(
              ChangeCompassPersonalityStateLoaded(
                currentPersonality: currentState.selectedPersonality,
                selectedPersonality: currentState.selectedPersonality,
              ),
            );
            emitPresentation(const ChangeCompassPersonalitySuccess());
          },
        );
      },
    );
  }
}
