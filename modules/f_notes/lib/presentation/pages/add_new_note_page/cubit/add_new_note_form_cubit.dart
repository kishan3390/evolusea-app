import 'package:core/domain/enums/mood.dart';
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:f_notes/presentation/pages/add_new_note_page/cubit/add_new_note_form_state.dart';
import 'package:injectable/injectable.dart';

const int _titleFieldMaxLength = 150;
const int _descriptionFieldMaxLength = 3000;

@injectable
class AddNewNoteFormCubit extends DorCubit<AddNewNoteFormState> {
  AddNewNoteFormCubit()
    : super(
        const AddNewNoteFormState(
          titleField: RequiredLengthRestrictedField.pure(maxLength: _titleFieldMaxLength),
          descriptionField: OptionalLengthRestrictedField.pure(maxLength: _descriptionFieldMaxLength),
          moodField: RequiredGenericField<Mood>.pure(),
        ),
      );

  void init({required Note? note}) {
    if (note != null) {
      changeTitle(note.title);
      changeDescription(note.description ?? '');
      changeMood(note.mood);
    }
  }

  void submitForm() {
    final RequiredLengthRestrictedField titleField = RequiredLengthRestrictedField.dirty(
      value: state.titleField.value,
      maxLength: _titleFieldMaxLength,
    );
    final OptionalLengthRestrictedField descriptionField = OptionalLengthRestrictedField.dirty(
      value: state.descriptionField.value,
      maxLength: _descriptionFieldMaxLength,
    );
    final RequiredGenericField<Mood> moodField = RequiredGenericField<Mood>.dirty(value: state.moodField.value);
    emit(state.copyWith(titleField: titleField, descriptionField: descriptionField, moodField: moodField));
  }

  void changeTitle(String newTitle) {
    final RequiredLengthRestrictedField titleField = RequiredLengthRestrictedField.dirty(
      value: newTitle.trim(),
      maxLength: _titleFieldMaxLength,
    );
    emit(state.copyWith(titleField: titleField));
  }

  void changeDescription(String newDescription) {
    final OptionalLengthRestrictedField descriptionField = OptionalLengthRestrictedField.dirty(
      value: newDescription,
      maxLength: _descriptionFieldMaxLength,
    );
    emit(state.copyWith(descriptionField: descriptionField));
  }

  void changeMood(Mood newMood) {
    final RequiredGenericField<Mood> moodField = RequiredGenericField<Mood>.dirty(value: newMood);
    emit(state.copyWith(moodField: moodField));
  }
}
