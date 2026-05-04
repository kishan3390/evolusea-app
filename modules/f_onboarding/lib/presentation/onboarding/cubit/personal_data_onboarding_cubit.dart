import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/domain/enums/belief_system.dart';
import 'package:core/domain/enums/compass_personality.dart';
import 'package:core/domain/enums/country_code.dart';
import 'package:core/domain/enums/goal.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_user/domain/model/profile.dart';
import 'package:d_user/domain/model/profile_request.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:f_onboarding/presentation/onboarding/cubit/personal_data_onboarding_presentation_event.dart';
import 'package:f_onboarding/presentation/onboarding/cubit/personal_data_onboarding_state.dart';
import 'package:injectable/injectable.dart';

const int _aboutYouMaxLength = 3000;
const int _usernameMaxLength = 30;

@injectable
class PersonalDataOnboardingCubit extends DorCubit<PersonalDataOnboardingState>
    with BlocPresentationMixin<PersonalDataOnboardingState, PersonalDataOnboardingPresentationEvent> {
  PersonalDataOnboardingCubit(this._userService, this._analyticsService)
    : super(
        PersonalDataOnboardingAggregateState(
          goal: Goal.values.first,
          compassPersonality: CompassPersonality.values.first,
          firstStep: const PersonalDataOnboardingFirstStep(
            username: RequiredLengthRestrictedField.pure(maxLength: _usernameMaxLength),
            beliefSystem: RequiredGenericField<BeliefSystem>.pure(),
            countryCode: RequiredGenericField<CountryCode>.pure(),
            aboutYou: OptionalLengthRestrictedField.pure(
              maxLength: _aboutYouMaxLength,
            ),
          ),
        ),
      ) {
    init();
  }

  final UserService _userService;
  final AnalyticsService _analyticsService;

  Goal goal = Goal.values.first;
  CompassPersonality compassPersonality = CompassPersonality.values.first;

  void init() => unawaited(_analyticsService.logEvent(event: AnalyticsEventTypes.onboardingProfileSetup));

  void logProfileSetupProvided() {
    final PersonalDataOnboardingAggregateState state = this.state as PersonalDataOnboardingAggregateState;
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.onboardingProfileSetupProvided,
        parameters: <String, Object>{
          AnalyticsEventParameterKeys.country: state.firstStep.countryCode.value?.code ?? '',
          AnalyticsEventParameterKeys.belief: state.firstStep.beliefSystem.value?.value ?? '',
        },
      ),
    );
  }

  void logPrivacyPolicyViewed() {
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.onboardingPrivacyPolicyViewed,
      ),
    );
  }

  void logGoalViewed() {
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.onboardingGoalViewed,
      ),
    );
  }

  void logCompassPersonalityViewed() {
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.onboardingCompassPersonalityInfoViewed,
      ),
    );
  }

  void logOnboardingCompletedViewed() {
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.onboardingCompletedViewed,
      ),
    );
  }

  void logGoalSelected(Goal selectedGoal) {
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.onboardingGoalSelected,
        parameters: <String, Object>{
          AnalyticsEventParameterKeys.goal: selectedGoal.value,
        },
      ),
    );
  }

  void logCompassPersonalitySelectionViewed() {
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.onboardingCompassPersonalitySelectionViewed,
      ),
    );
  }

  void logCompassPersonalitySelected(CompassPersonality selectedCompassPersonality) {
    unawaited(
      _analyticsService.logEvent(
        event: AnalyticsEventTypes.onboardingCompassPersonalitySelected,
        parameters: <String, Object>{
          AnalyticsEventParameterKeys.compassPersonality: selectedCompassPersonality.value,
        },
      ),
    );
  }

  void setGoal(Goal selectedGoal) {
    goal = selectedGoal;
    final PersonalDataOnboardingAggregateState state = this.state as PersonalDataOnboardingAggregateState;
    emit(
      state.copyWith(
        goal: goal,
      ),
    );
  }

  void setCompassPersonality(CompassPersonality selectedCompassPersonality) {
    compassPersonality = selectedCompassPersonality;
    final PersonalDataOnboardingAggregateState state = this.state as PersonalDataOnboardingAggregateState;
    emit(
      state.copyWith(
        compassPersonality: compassPersonality,
      ),
    );
  }

  void updateFirstStepUsername(String value) {
    final PersonalDataOnboardingAggregateState state = this.state as PersonalDataOnboardingAggregateState;
    emit(
      state.copyWith(
        firstStep: state.firstStep.copyWith(
          username: RequiredLengthRestrictedField.dirty(
            maxLength: _usernameMaxLength,
            value: value.trim(),
          ),
        ),
      ),
    );
  }

  void updateFirstStepBeliefSystem(BeliefSystem value) {
    final PersonalDataOnboardingAggregateState state = this.state as PersonalDataOnboardingAggregateState;
    emit(
      state.copyWith(
        firstStep: state.firstStep.copyWith(beliefSystem: RequiredGenericField<BeliefSystem>.dirty(value: value)),
      ),
    );
  }

  void updateFirstStepCountryCode(CountryCode value) {
    final PersonalDataOnboardingAggregateState state = this.state as PersonalDataOnboardingAggregateState;
    emit(
      state.copyWith(
        firstStep: state.firstStep.copyWith(countryCode: RequiredGenericField<CountryCode>.dirty(value: value)),
      ),
    );
  }

  void updateFirstStepAboutYou(String value) {
    final PersonalDataOnboardingAggregateState state = this.state as PersonalDataOnboardingAggregateState;
    emit(
      state.copyWith(
        firstStep: state.firstStep.copyWith(
          aboutYou: OptionalLengthRestrictedField.dirty(maxLength: _aboutYouMaxLength, value: value),
        ),
      ),
    );
  }

  void invalidateFirstStep() {
    final PersonalDataOnboardingAggregateState state = this.state as PersonalDataOnboardingAggregateState;
    emit(
      state.copyWith(
        firstStep: state.firstStep.copyWith(
          username: RequiredLengthRestrictedField.dirty(
            maxLength: _usernameMaxLength,
            value: state.firstStep.username.value,
          ),
          beliefSystem: RequiredGenericField<BeliefSystem>.dirty(value: state.firstStep.beliefSystem.value),
          countryCode: RequiredGenericField<CountryCode>.dirty(value: state.firstStep.countryCode.value),
          aboutYou: OptionalLengthRestrictedField.dirty(
            maxLength: _aboutYouMaxLength,
            value: state.firstStep.aboutYou.value,
          ),
        ),
      ),
    );
  }

  Future<void> finish() async {
    final PersonalDataOnboardingAggregateState state = this.state as PersonalDataOnboardingAggregateState;
    emit(state.copyWith(isLoading: true));
    String? errorMessage;
    if (state.firstStep.isValid) {
      final Either<HttpError, Profile> result = await _createProfile(
        state.firstStep.username.value!.trim(),
        state.firstStep.beliefSystem.value!,
        state.firstStep.countryCode.value!,
        state.firstStep.aboutYou.value?.isNotEmpty ?? false ? state.firstStep.aboutYou.value : null,
      );
      final bool canProceed = result.fold(
        (HttpError error) {
          // If the profile already exists, we can proceed to send the compass config
          if (error is UnprocessableContentError) {
            return true;
          }
          errorMessage = error.message;
          return false;
        },
        (Profile profile) => true,
      );
      if (!canProceed) {
        emitPresentation(PersonalDataOnboardingError(message: errorMessage));
        emit(state.copyWith(isLoading: false));
        return;
      }
      final Either<HttpError, void> configResult = await _userService.sendCompassConfig(goal, compassPersonality);
      configResult.fold(
        (HttpError error) => emitPresentation(const PersonalDataOnboardingError()),
        (void _) {
          unawaited(
            _analyticsService.logEvent(
              event: AnalyticsEventTypes.onboardingCompleted,
            ),
          );
          emitPresentation(const PersonalDataOnboardingSuccess());
        },
      );
    } else {
      invalidateFirstStep();
    }
    emit(state.copyWith(isLoading: false));
  }

  Future<Either<HttpError, Profile>> _createProfile(
    String username,
    BeliefSystem beliefSystem,
    CountryCode countryCode,
    String? aboutYou,
  ) async {
    final ProfileRequest request = ProfileRequest(
      username: username,
      belief: beliefSystem,
      countryCode: countryCode,
      biography: aboutYou,
    );
    return _userService.createProfile(request);
  }
}
