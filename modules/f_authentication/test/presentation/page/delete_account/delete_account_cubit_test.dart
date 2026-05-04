import 'package:bloc_test/bloc_test.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/delete_account_error.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reauthenticate_with_credentials_exception.dart';
import 'package:d_firebase_authentication/domain/auth/model/exceptions/reauthenticate_with_provider_exception.dart'
    as provider_reauth;
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/delete_user_use_case.dart';
import 'package:f_authentication/presentation/page/delete_account/cubit/delete_account__presentation_event.dart';
import 'package:f_authentication/presentation/page/delete_account/cubit/delete_account_cubit.dart';
import 'package:f_authentication/presentation/page/delete_account/cubit/delete_account_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'delete_account_cubit_test.mocks.dart';

@GenerateMocks(<Type>[AuthService, DeleteUserUseCase])
void main() {
  late DeleteAccountCubit cubit;
  late MockAuthService authService;
  late DeleteUserUseCase deleteUserUseCase;

  setUp(() {
    authService = MockAuthService();
    deleteUserUseCase = MockDeleteUserUseCase();

    cubit = DeleteAccountCubit(authService, deleteUserUseCase);
  });

  const String email = 'test@example.com';
  const EmailLoggedUser emailUser = EmailLoggedUser(email: email, id: 'id', emailVerified: true, isNewUser: false);
  const GoogleLoggedUser googleUser = GoogleLoggedUser(email: email, id: 'id', emailVerified: true, isNewUser: false);

  group('DeleteAccountCubit', () {
    setUp(() {
      when(authService.currentUser).thenReturn(emailUser);
    });

    blocTest<DeleteAccountCubit, DeleteAccountState>(
      'init should emit DeleteAccountStateLoaded',
      build: () => cubit,
      act: (_) => cubit.init(),
      expect: () => <DeleteAccountStateLoaded>[
        const DeleteAccountStateLoaded(
          passwordField: RequiredGenericField<String>.pure(),
          status: DeleteAccountStatus.idle,
          email: email,
          user: emailUser,
        ),
      ],
    );

    blocTest<DeleteAccountCubit, DeleteAccountState>(
      'changePassword should update the password field',
      build: () => cubit,
      setUp: () {
        cubit.init();
      },
      act: (_) => cubit.changePassword('newPassword'),
      expect: () => <DeleteAccountState>[
        const DeleteAccountStateLoaded(
          passwordField: RequiredGenericField<String>.dirty(value: 'newPassword'),
          status: DeleteAccountStatus.idle,
          email: email,
          user: emailUser,
        ),
      ],
    );

    group('deleteAccount', () {
      blocTest<DeleteAccountCubit, DeleteAccountState>(
        'deleteAccount should delete email account and emit success event',
        build: () => cubit,
        setUp: () {
          when(
            authService.reauthenticate(any),
          ).thenAnswer((_) async => const Success<ReauthenticateWithCredentialError, void>(null));
          when(deleteUserUseCase()).thenAnswer((_) async => const Success<DeleteAccountError, void>(null));
          cubit
            ..init()
            ..changePassword('newPassword');
        },
        act: (_) => cubit.deleteAccount(),
        expect: () => <DeleteAccountState>[
          const DeleteAccountStateLoaded(
            passwordField: RequiredGenericField<String>.dirty(value: 'newPassword'),
            status: DeleteAccountStatus.loading,
            email: email,
            user: emailUser,
          ),
          const DeleteAccountStateLoaded(
            passwordField: RequiredGenericField<String>.dirty(value: 'newPassword'),
            status: DeleteAccountStatus.idle,
            email: email,
            user: emailUser,
          ),
        ],
        verify: (_) {
          verify(authService.reauthenticate(any)).called(1);
          verify(deleteUserUseCase()).called(1);
        },
      );

      blocTest<DeleteAccountCubit, DeleteAccountState>(
        'deleteAccount should emit error event on reauthentication failure',
        build: () => cubit,
        setUp: () {
          when(
            authService.reauthenticate(any),
          ).thenAnswer((_) async => const Failure<ReauthenticateWithCredentialError, void>(WrongPassword()));
          cubit
            ..init()
            ..changePassword('newPassword');
        },
        act: (_) => cubit.deleteAccount(),
        expect: () => <DeleteAccountState>[
          const DeleteAccountStateLoaded(
            passwordField: RequiredGenericField<String>.dirty(value: 'newPassword'),
            status: DeleteAccountStatus.loading,
            email: email,
            user: emailUser,
          ),
          const DeleteAccountStateLoaded(
            passwordField: RequiredGenericField<String>.withError(error: CredentialsAreInvalid(), value: 'newPassword'),
            status: DeleteAccountStatus.idle,
            user: emailUser,
            email: email,
          ),
        ],
      );

      blocTest<DeleteAccountCubit, DeleteAccountState>(
        'deleteAccount should delete provider account and emit success event',
        build: () => cubit,
        setUp: () {
          when(authService.currentUser).thenReturn(googleUser);
          when(deleteUserUseCase()).thenAnswer((_) async => const Success<DeleteAccountError, void>(null));
          cubit
            ..init()
            ..changePassword('newPassword');
        },
        act: (_) => cubit.deleteAccount(),
        expect: () {
          expect(cubit.presentation, emits(isA<DeleteAccountDeleted>()));
          return <DeleteAccountStateLoaded>[
            const DeleteAccountStateLoaded(
              passwordField: RequiredGenericField<String>.dirty(value: 'newPassword'),
              status: DeleteAccountStatus.loading,
              email: email,
              user: googleUser,
            ),
            const DeleteAccountStateLoaded(
              passwordField: RequiredGenericField<String>.dirty(value: 'newPassword'),
              status: DeleteAccountStatus.idle,
              email: email,
              user: googleUser,
            ),
          ];
        },
        verify: (_) {
          verify(deleteUserUseCase()).called(1);
        },
      );

      blocTest<DeleteAccountCubit, DeleteAccountState>(
        'deleteAccount should reauthenticate with provider on RequiresRecentLogin',
        build: () => cubit,
        setUp: () {
          int deleteUserUseCaseCallCount = 0;
          when(authService.currentUser).thenReturn(googleUser);
          when(deleteUserUseCase()).thenAnswer((_) async {
            if (deleteUserUseCaseCallCount == 0) {
              deleteUserUseCaseCallCount++;
              return const Failure<DeleteAccountError, void>(RequiresRecentLogin());
            }
            return const Success<DeleteAccountError, void>(null);
          });
          when(
            authService.reauthenticateWithProvider(),
          ).thenAnswer((_) async => const Success<provider_reauth.ReauthenticateWithProviderError, void>(null));

          cubit.init();
        },
        act: (_) => cubit.deleteAccount(),

        verify: (_) {
          verify(authService.reauthenticateWithProvider()).called(1);
        },
      );

      test(
        'deleteAccount should emit DeleteAccountReauthFailure when reauthentication throws ReauthenticationFailure',
        () async {
          when(authService.currentUser).thenReturn(googleUser);
          when(
            deleteUserUseCase(),
          ).thenAnswer((_) async => const Failure<DeleteAccountError, void>(RequiresRecentLogin()));
          when(
            authService.reauthenticateWithProvider(),
          ).thenAnswer(
            (_) async => const Failure<provider_reauth.ReauthenticateWithProviderError, void>(
              provider_reauth.ReauthenticationFailure(),
            ),
          );

          cubit.init();

          expect(
            cubit.presentation,
            emits(isA<DeleteAccountReauthFailure>()),
          );

          await cubit.deleteAccount();
        },
      );

      test(
        'deleteAccount should emit DeleteAccountReauthFailure when reauthentication throws UserMismatch',
        () async {
          when(authService.currentUser).thenReturn(googleUser);
          when(
            deleteUserUseCase(),
          ).thenAnswer((_) async => const Failure<DeleteAccountError, void>(RequiresRecentLogin()));
          when(authService.reauthenticateWithProvider()).thenAnswer(
            (_) async =>
                const Failure<provider_reauth.ReauthenticateWithProviderError, void>(provider_reauth.UserMismatch()),
          );

          cubit.init();

          expect(
            cubit.presentation,
            emits(isA<DeleteAccountReauthFailure>()),
          );

          await cubit.deleteAccount();
        },
      );

      test(
        'deleteAccount should emit DeleteAccountReauthFailure when reauthentication throws UserNotFound',
        () async {
          when(authService.currentUser).thenReturn(googleUser);
          when(
            deleteUserUseCase(),
          ).thenAnswer((_) async => const Failure<DeleteAccountError, void>(RequiresRecentLogin()));
          when(authService.reauthenticateWithProvider()).thenAnswer(
            (_) async =>
                const Failure<provider_reauth.ReauthenticateWithProviderError, void>(provider_reauth.UserNotFound()),
          );

          cubit.init();

          expect(
            cubit.presentation,
            emits(isA<DeleteAccountReauthFailure>()),
          );

          await cubit.deleteAccount();
        },
      );
    });
  });
}
