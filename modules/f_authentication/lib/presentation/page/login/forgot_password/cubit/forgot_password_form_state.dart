import 'package:core/presentation/formz/fields/email_field.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

class ForgotPasswordFormState extends Equatable with FormzMixin {
  final RequiredEmailField emailField;

  const ForgotPasswordFormState({required this.emailField});

  ForgotPasswordFormState copyWith({RequiredEmailField? emailField}) =>
      ForgotPasswordFormState(emailField: emailField ?? this.emailField);

  @override
  List<FormzInput<dynamic, ValidationError>> get inputs => <FormzInput<dynamic, ValidationError>>[emailField];

  @override
  List<Object?> get props => <Object?>[...inputs];
}
