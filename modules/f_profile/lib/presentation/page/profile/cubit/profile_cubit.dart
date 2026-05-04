import 'dart:async';

import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:core/domain/enums/belief_system.dart';
import 'package:core/domain/enums/country_code.dart';
import 'package:core/domain/general/service/general_service.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:d_payments/utils/payment_errors.dart';
import 'package:d_user/domain/model/profile.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:f_profile/presentation/page/profile/cubit/profile_presentation_event.dart';
import 'package:f_profile/presentation/page/profile/cubit/profile_state.dart';
import 'package:injectable/injectable.dart';
import 'package:purchases_flutter/models/customer_info_wrapper.dart';

@injectable
class ProfileCubit extends DorCubit<ProfileState> with BlocPresentationMixin<ProfileState, ProfilePresentationEvent> {
  final AuthService _authService;
  final LogoutUseCase _logoutUseCase;
  final UserService _userService;
  final PaymentService _paymentService;
  final GeneralService _generalService;

  ProfileCubit(
    this._authService,
    this._logoutUseCase,
    this._userService,
    this._paymentService,
    this._generalService,
  ) : super(const ProfileStateInitial()) {
    _registerListener();
  }

  StreamSubscription<UserEvent>? _streamSubscription;

  StreamSubscription<PaymentEvent>? _paymentStreamSubscription;

  Profile? _profile;

  Future<void> _registerListener() async {
    await _streamSubscription?.cancel();
    _streamSubscription = _userService.eventStream.listen((UserEvent event) async {
      if (event == UserEvent.personalDetailsChanged || event == UserEvent.compassChanged) {
        await init();
      }
    });
    await _paymentStreamSubscription?.cancel();
    _paymentStreamSubscription = _paymentService.paymentStream.listen((PaymentEvent event) async {
      // Offline hack to update the profile when the payment is done
      // We don't call Backend here because RevenueCat didn't update the profile yet
      if (event == PaymentEvent.premiumGranted || event == PaymentEvent.premiumRevoked) {
        if (_profile == null) {
          return;
        }
        final LoggedUser loggedUser = _authService.currentUser!;
        _profile = _profile?.copyWith(isPremium: event == PaymentEvent.premiumGranted);
        emit(
          ProfileStateLoaded(
            loggedUser: loggedUser,
            email: switch (loggedUser) {
              EmailLoggedUser(email: final String email) ||
              GoogleLoggedUser(email: final String email) ||
              AppleLoggedUser(email: final String email) => email,
            },
            username: _profile!.username,
            countryCode: _profile!.countryCode,
            belief: _profile!.belief,
            isPremium: _profile!.isPremium,
          ),
        );
      }
    });
  }

  Future<void> init() async {
    final LoggedUser loggedUser = _authService.currentUser!;

    final Either<HttpError, Profile> result = await _userService.getProfile(forceRefresh: true);

    result.fold(
      (HttpError error) {
        // TODO(BH-217): ErrorHandling
        emit(
          ProfileStateLoaded(
            loggedUser: loggedUser,
            email: switch (loggedUser) {
              EmailLoggedUser(email: final String email) ||
              GoogleLoggedUser(email: final String email) ||
              AppleLoggedUser(email: final String email) => email,
            },
            username: 'User',
            countryCode: CountryCode.thailand,
            belief: BeliefSystem.thaiBuddhism,
            isPremium: false,
          ),
        );
      },
      (Profile profile) {
        _profile = profile;
        emit(
          ProfileStateLoaded(
            loggedUser: loggedUser,
            email: switch (loggedUser) {
              EmailLoggedUser(email: final String email) ||
              GoogleLoggedUser(email: final String email) ||
              AppleLoggedUser(email: final String email) => email,
            },
            username: profile.username,
            countryCode: profile.countryCode,
            belief: profile.belief,
            isPremium: profile.isPremium,
          ),
        );
      },
    );
  }

  Future<void> openStore() async {
    final Either<PaymentError, CustomerInfo> result = await _paymentService.getCustomerInfo();
    await result.fold(
      (PaymentError error) {
        emitPresentation(const ProfileOpenStoreError());
      },
      (CustomerInfo customerInfo) async {
        if (customerInfo.managementURL == null) {
          emitPresentation(const ProfileOpenStoreError());
          return;
        }
        await _generalService.launchUrlInExternalBrowser(url: customerInfo.managementURL!);
      },
    );
  }

  Future<void> logout() async {
    emitPresentation(ProfileLoggedOut(isSuccessful: (await _logoutUseCase()).isSuccess()));
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
