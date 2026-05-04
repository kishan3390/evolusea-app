import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

enum DeleteAccountStatus { idle, loading }

sealed class DeleteAccountState extends Equatable {
  const DeleteAccountState();

  @override
  List<Object?> get props => <Object?>[];
}

class DeleteAccountStateInitial extends DeleteAccountState {
  const DeleteAccountStateInitial();
}

class DeleteAccountStateLoaded extends DeleteAccountState with FormzMixin {
  final RequiredGenericField<String> passwordField;
  final DeleteAccountStatus status;
  final String email;
  final LoggedUser user;

  const DeleteAccountStateLoaded({
    required this.passwordField,
    required this.status,
    required this.email,
    required this.user,
  });

  DeleteAccountStateLoaded copyWith({
    RequiredGenericField<String>? passwordField,
    String? email,
    DeleteAccountStatus? status,
    LoggedUser? user,
  }) => DeleteAccountStateLoaded(
    passwordField: passwordField ?? this.passwordField,
    email: email ?? this.email,
    status: status ?? this.status,
    user: user ?? this.user,
  );

  @override
  List<FormzInput<dynamic, ValidationError>> get inputs => <FormzInput<dynamic, ValidationError>>[passwordField];

  @override
  List<Object?> get props => <Object?>[...inputs, email, status, user];
}
