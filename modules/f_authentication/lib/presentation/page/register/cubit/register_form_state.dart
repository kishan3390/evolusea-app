import 'package:core/presentation/formz/fields/checkbox_field.dart';
import 'package:core/presentation/formz/fields/email_field.dart';
import 'package:core/presentation/formz/fields/password_field.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

class RegisterFormState extends Equatable with FormzMixin {
  final RequiredEmailField emailField;
  final PasswordField passwordField;
  final RequiredCheckboxField legalDisclaimerField;

  const RegisterFormState({required this.emailField, required this.passwordField, required this.legalDisclaimerField});

  RegisterFormState copyWith({
    RequiredEmailField? emailField,
    PasswordField? passwordField,
    RequiredCheckboxField? legalDisclaimerField,
  }) => RegisterFormState(
    emailField: emailField ?? this.emailField,
    passwordField: passwordField ?? this.passwordField,
    legalDisclaimerField: legalDisclaimerField ?? this.legalDisclaimerField,
  );

  @override
  List<FormzInput<dynamic, ValidationError>> get inputs => <FormzInput<dynamic, ValidationError>>[
    emailField,
    passwordField,
    legalDisclaimerField,
  ];

  @override
  List<Object?> get props => <Object?>[...inputs];
}
