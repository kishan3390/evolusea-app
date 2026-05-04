import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/domain/enums/belief_system.dart';
import 'package:core/domain/enums/country_code.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:core/presentation/formz/fields/regex_restricted_field.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_user/domain/model/profile.dart';
import 'package:d_user/domain/model/profile_request.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:f_profile/presentation/page/personal_data/cubit/edit_personal_data_presentation_event.dart';
import 'package:f_profile/presentation/page/personal_data/cubit/edit_personal_data_state.dart';
import 'package:injectable/injectable.dart';

const int _aboutYouMaxLength = 3000;
final RegExp _usernameRegExp = RegExp(r'^(?![_-])[A-Za-z0-9\u0E00-\u0E7F_-]{1,30}$');

@injectable
class EditPersonalDataCubit extends DorCubit<EditPersonalDataState>
    with BlocPresentationMixin<EditPersonalDataState, EditPersonalDataPresentationEvent> {
  final UserService _userService;

  EditPersonalDataCubit(this._userService) : super(const EditPersonalDataStateInitial());

  Future<void> init() async {
    final Either<HttpError, Profile> result = await _userService.getProfile();

    result.fold(
      (HttpError error) {
        emit(const EditPersonalDataStateError());
      },
      (Profile profile) {
        emit(
          EditPersonalDataStateLoaded(
            username: RegexRestrictedField.pure(
              isRequired: true,
              pattern: _usernameRegExp,
              value: profile.username,
            ),
            beliefSystem: RequiredGenericField<BeliefSystem>.pure(
              value: profile.belief,
            ),
            countryCode: RequiredGenericField<CountryCode>.pure(
              value: profile.countryCode,
            ),
            aboutYou: OptionalLengthRestrictedField.pure(
              maxLength: _aboutYouMaxLength,
              value: profile.biography,
            ),
          ),
        );
      },
    );
  }

  void updateUsername(String value) {
    final EditPersonalDataState currentState = state;
    if (currentState is EditPersonalDataStateLoaded) {
      emit(
        currentState.copyWith(
          username: RegexRestrictedField.dirty(
            isRequired: true,
            pattern: _usernameRegExp,
            value: value,
          ),
        ),
      );
    }
  }

  void updateBeliefSystem(BeliefSystem value) {
    final EditPersonalDataState currentState = state;
    if (currentState is EditPersonalDataStateLoaded) {
      emit(
        currentState.copyWith(
          beliefSystem: RequiredGenericField<BeliefSystem>.dirty(value: value),
        ),
      );
    }
  }

  void updateCountryCode(CountryCode value) {
    final EditPersonalDataState currentState = state;
    if (currentState is EditPersonalDataStateLoaded) {
      emit(
        currentState.copyWith(
          countryCode: RequiredGenericField<CountryCode>.dirty(value: value),
        ),
      );
    }
  }

  void updateAboutYou(String value) {
    final EditPersonalDataState currentState = state;
    if (currentState is EditPersonalDataStateLoaded) {
      emit(
        currentState.copyWith(
          aboutYou: OptionalLengthRestrictedField.dirty(
            maxLength: _aboutYouMaxLength,
            value: value,
          ),
        ),
      );
    }
  }

  void invalidateFields() {
    final EditPersonalDataState currentState = state;
    if (currentState is EditPersonalDataStateLoaded) {
      emit(
        currentState.copyWith(
          username: RegexRestrictedField.dirty(
            isRequired: true,
            pattern: _usernameRegExp,
            value: currentState.username.value,
          ),
          beliefSystem: RequiredGenericField<BeliefSystem>.dirty(
            value: currentState.beliefSystem.value,
          ),
          countryCode: RequiredGenericField<CountryCode>.dirty(
            value: currentState.countryCode.value,
          ),
          aboutYou: OptionalLengthRestrictedField.dirty(
            maxLength: _aboutYouMaxLength,
            value: currentState.aboutYou.value,
          ),
        ),
      );
    }
  }

  Future<void> save() async {
    final EditPersonalDataState currentState = state;
    if (currentState is! EditPersonalDataStateLoaded) {
      return;
    }

    if (!currentState.isValid) {
      invalidateFields();
      return;
    }

    emit(currentState.copyWith(isLoading: true));

    final ProfileRequest request = ProfileRequest(
      username: currentState.username.value!,
      belief: currentState.beliefSystem.value!,
      countryCode: currentState.countryCode.value!,
      biography: currentState.aboutYou.value?.isNotEmpty ?? false ? currentState.aboutYou.value : null,
    );

    final Either<HttpError, Profile> result = await _userService.updateProfile(request);

    result.fold(
      (HttpError error) {
        emitPresentation(const EditPersonalDataError());
        emit(currentState.copyWith(isLoading: false));
      },
      (Profile profile) {
        emit(currentState.copyWith(isLoading: false));
        emitPresentation(const EditPersonalDataSuccess());
      },
    );
  }
}
