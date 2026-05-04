import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:core/domain/enums/mood.dart';

class AddNewNoteFormState extends Equatable with FormzMixin {
  final RequiredLengthRestrictedField titleField;
  final OptionalLengthRestrictedField descriptionField;
  final RequiredGenericField<Mood> moodField;

  const AddNewNoteFormState({required this.titleField, required this.descriptionField, required this.moodField});

  AddNewNoteFormState copyWith({
    RequiredLengthRestrictedField? titleField,
    OptionalLengthRestrictedField? descriptionField,
    RequiredGenericField<Mood>? moodField,
  }) => AddNewNoteFormState(
    titleField: titleField ?? this.titleField,
    descriptionField: descriptionField ?? this.descriptionField,
    moodField: moodField ?? this.moodField,
  );

  @override
  List<FormzInput<dynamic, ValidationError>> get inputs => <FormzInput<dynamic, ValidationError>>[
    titleField,
    descriptionField,
    moodField,
  ];

  @override
  List<Object?> get props => <Object?>[...inputs];
}
