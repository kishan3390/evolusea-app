import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:core/domain/enums/belief_system.dart';
import 'package:core/domain/enums/country_code.dart';
import 'package:core/domain/general/service/general_service.dart';
import 'package:core/generated/l10n.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:d_user/domain/model/profile.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:f_profile/presentation/page/profile/cubit/profile_cubit.dart';
import 'package:f_profile/presentation/page/profile/cubit/profile_presentation_event.dart';
import 'package:f_profile/presentation/page/profile/cubit/profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'profile_cubit_test.mocks.dart';

@GenerateMocks(<Type>[
  AuthService,
  LogoutUseCase,
  UserService,
  PaymentService,
  GeneralService,
])
void main() {
  late AuthService authService;
  late LogoutUseCase logoutUseCase;
  late UserService userService;
  late PaymentService paymentService;
  late GeneralService generalService;
  late ProfileCubit cubit;

  setUpAll(() async {
    await CoreStrings.load(const Locale('en'));
  });

  setUp(() {
    authService = MockAuthService();
    logoutUseCase = MockLogoutUseCase();
    userService = MockUserService();
    paymentService = MockPaymentService();
    generalService = MockGeneralService();
    cubit = ProfileCubit(
      authService,
      logoutUseCase,
      userService,
      paymentService,
      generalService,
    );

    when(userService.eventStream).thenAnswer((_) => const Stream<UserEvent>.empty());
    when(paymentService.paymentStream).thenAnswer((_) => const Stream<PaymentEvent>.empty());
  });

  const String email = 'email';
  const EmailLoggedUser loggedUser = EmailLoggedUser(email: email, emailVerified: true, id: 'id', isNewUser: false);

  final Profile profile = Profile(
    id: 'profile-id',
    accountId: 'account-id',
    username: 'TestUser',
    countryCode: CountryCode.thailand,
    belief: BeliefSystem.thaiBuddhism,
    biography: 'Test bio',
    createdAt: DateTime(2025, 1, 1),
    updatedAt: DateTime(2025, 1, 1),
    isPremium: false,
  );

  group('init', () {
    blocTest<ProfileCubit, ProfileState>(
      'should emit ProfileStateLoaded with profile data when getProfile succeeds',
      build: () => cubit,
      setUp: () {
        when(authService.currentUser).thenReturn(loggedUser);
        when(userService.getProfile(forceRefresh: true)).thenAnswer((_) async => Success<HttpError, Profile>(profile));
      },
      act: (_) => cubit.init(),
      expect: () => <ProfileState>[
        ProfileStateLoaded(
          loggedUser: loggedUser,
          email: email,
          username: profile.username,
          countryCode: profile.countryCode,
          belief: profile.belief,
          isPremium: profile.isPremium,
        ),
      ],
    );

    blocTest<ProfileCubit, ProfileState>(
      'should emit ProfileStateLoaded with default values when getProfile fails',
      build: () => cubit,
      setUp: () {
        when(authService.currentUser).thenReturn(loggedUser);
        when(userService.getProfile(forceRefresh: true)).thenAnswer(
          (_) async => const Failure<HttpError, Profile>(UnknownHttpError(statusCode: 500)),
        );
      },
      act: (_) => cubit.init(),
      expect: () => <ProfileState>[
        const ProfileStateLoaded(
          loggedUser: loggedUser,
          email: email,
          username: 'User',
          countryCode: CountryCode.thailand,
          belief: BeliefSystem.thaiBuddhism,
          isPremium: false,
        ),
      ],
    );
  });

  group('logout', () {
    test('should call logoutUseCase and emit SettingsLoggedOut', () {
      when(logoutUseCase()).thenAnswer((_) async => const Success<FirebaseError, void>(null));

      expect(cubit.presentation, emits(isA<ProfileLoggedOut>()));
      cubit.logout();

      verify(logoutUseCase()).called(1);
    });
  });
}
