
import 'package:core/presentation/formz/fields/formz_fields.dart';
import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:f_paths/presentation/pages/add_new_note_page/cubit/add_new_path_form_state.dart';
import 'package:injectable/injectable.dart';

const int _titleFieldMaxLength = 150;
const int _descriptionFieldMaxLength = 3000;

@injectable
class AddNewPathFormCubit extends DorCubit<AddNewPathFormState> {
  AddNewPathFormCubit()
    : super(
        const AddNewPathFormState(
          titleField: RequiredLengthRestrictedField.pure(maxLength: _titleFieldMaxLength),
          descriptionField: OptionalLengthRestrictedField.pure(maxLength: _descriptionFieldMaxLength),
          dateField: RequiredGenericField<DateTime>.pure(),
        ),
      );

  void init({required UserPath? path}) {
    if (path != null) {
      changeTitle(path.title);
      changeDescription(path.description ?? '');
      changeDate(path.date);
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
    final RequiredGenericField<DateTime> dateField = RequiredGenericField<DateTime>.dirty(value: state.dateField.value);
    emit(state.copyWith(titleField: titleField, descriptionField: descriptionField, dateField: dateField));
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

  void changeDate(DateTime newDate) {
    final RequiredGenericField<DateTime> dateField = RequiredGenericField<DateTime>.dirty(value: newDate);
    emit(state.copyWith(dateField: dateField));
  }
}
