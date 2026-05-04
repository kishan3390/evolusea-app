import 'package:equatable/equatable.dart';

class CreatePathRequest extends Equatable {
  final String title;
  final String? description;
  final DateTime date;

  const CreatePathRequest({
    required this.title,
    required this.description,
    required this.date,
  });

  @override
  List<Object?> get props => <Object?>[title, description, date];
}
