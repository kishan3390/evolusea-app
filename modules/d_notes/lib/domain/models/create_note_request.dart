import 'package:core/domain/enums/mood.dart';
import 'package:equatable/equatable.dart';

class CreateNoteRequest extends Equatable {
  final String title;
  final String? description;
  final Mood mood;
  final bool anonymousSharingEnabled;

  const CreateNoteRequest({
    required this.title,
    required this.description,
    required this.mood,
    required this.anonymousSharingEnabled,
  });

  @override
  List<Object?> get props => <Object?>[title, description, mood, anonymousSharingEnabled];
}
