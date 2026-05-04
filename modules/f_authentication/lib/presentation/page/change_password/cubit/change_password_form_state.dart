import 'package:core/presentation/formz/fields/password_field.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:equatable/equatable.dart';
import 'package:f_authentication/presentation/page/change_password/formz/change_current_password_field.dart';
import 'package:formz/formz.dart';

class ChangePasswordFormState extends Equatable with FormzMixin {
  final CurrentPasswordField currentPasswordField;
  final PasswordField newPasswordField;

  const ChangePasswordFormState({required this.currentPasswordField, required this.newPasswordField});

  ChangePasswordFormState copyWith({CurrentPasswordField? currentPasswordField, PasswordField? newPasswordField}) =>
      ChangePasswordFormState(
        currentPasswordField: currentPasswordField ?? this.currentPasswordField,
        newPasswordField: newPasswordField ?? this.newPasswordField,
      );

  @override
  List<FormzInput<dynamic, ValidationError>> get inputs => <FormzInput<dynamic, ValidationError>>[
    currentPasswordField,
    newPasswordField,
  ];

  @override
  List<Object?> get props => <Object?>[...inputs];
}
