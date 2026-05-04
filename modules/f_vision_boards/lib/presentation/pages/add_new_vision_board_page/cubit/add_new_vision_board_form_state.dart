import 'package:core/presentation/formz/fields/length_restricted_field.dart';
import 'package:core/presentation/formz/fields/validation_error.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

class AddNewVisionBoardFormState extends Equatable with FormzMixin {
  final RequiredLengthRestrictedField titleField;
  final OptionalLengthRestrictedField descriptionField;
  final List<UserPath> selectedPaths;
  final List<Note> selectedNotes;
  final List<WisdomStory> selectedWisdomStories;

  const AddNewVisionBoardFormState({
    required this.titleField,
    required this.descriptionField,
    this.selectedPaths = const <UserPath>[],
    this.selectedNotes = const <Note>[],
    this.selectedWisdomStories = const <WisdomStory>[],
  });

  AddNewVisionBoardFormState copyWith({
    RequiredLengthRestrictedField? titleField,
    OptionalLengthRestrictedField? descriptionField,
    List<UserPath>? selectedPaths,
    List<Note>? selectedNotes,
    List<WisdomStory>? selectedWisdomStories,
  }) => AddNewVisionBoardFormState(
    titleField: titleField ?? this.titleField,
    descriptionField: descriptionField ?? this.descriptionField,
    selectedPaths: selectedPaths ?? this.selectedPaths,
    selectedNotes: selectedNotes ?? this.selectedNotes,
    selectedWisdomStories: selectedWisdomStories ?? this.selectedWisdomStories,
  );

  @override
  List<FormzInput<dynamic, ValidationError>> get inputs => <FormzInput<dynamic, ValidationError>>[
    titleField,
    descriptionField,
  ];

  @override
  List<Object?> get props => <Object?>[...inputs, selectedPaths, selectedNotes, selectedWisdomStories];
}
