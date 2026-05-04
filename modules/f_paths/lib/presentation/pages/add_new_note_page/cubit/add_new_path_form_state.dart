import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

class AddNewPathFormState extends Equatable with FormzMixin {
  final RequiredLengthRestrictedField titleField;
  final OptionalLengthRestrictedField descriptionField;
  final RequiredGenericField<DateTime> dateField;

  const AddNewPathFormState({required this.titleField, required this.descriptionField, required this.dateField});

  AddNewPathFormState copyWith({
    RequiredLengthRestrictedField? titleField,
    OptionalLengthRestrictedField? descriptionField,
    RequiredGenericField<DateTime>? dateField,
  }) => AddNewPathFormState(
    titleField: titleField ?? this.titleField,
    descriptionField: descriptionField ?? this.descriptionField,
    dateField: dateField ?? this.dateField,
  );

  @override
  List<FormzInput<dynamic, ValidationError>> get inputs => <FormzInput<dynamic, ValidationError>>[
    titleField,
    descriptionField,
    dateField,
  ];

  @override
  List<Object?> get props => <Object?>[...inputs];
}
