import 'package:core/presentation/formz/fields/email_field.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

class LoginFormState extends Equatable with FormzMixin {
  final RequiredEmailField emailField;
  final RequiredGenericField<String> passwordField;

  const LoginFormState({required this.emailField, required this.passwordField});

  LoginFormState copyWith({RequiredEmailField? emailField, RequiredGenericField<String>? passwordField}) =>
      LoginFormState(emailField: emailField ?? this.emailField, passwordField: passwordField ?? this.passwordField);

  @override
  List<FormzInput<dynamic, ValidationError>> get inputs => <FormzInput<dynamic, ValidationError>>[
    emailField,
    passwordField,
  ];

  @override
  List<Object?> get props => <Object?>[...inputs];
}
