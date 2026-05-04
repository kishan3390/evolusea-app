import 'package:equatable/equatable.dart';

class DailyQuote extends Equatable {
  final String id;
  final String date;
  final String userProfileId;
  final String language;
  final String belief;
  final String content;
  final DateTime createdAt;
  final DateTime updatedAt;

  const DailyQuote({
    required this.id,
    required this.date,
    required this.userProfileId,
    required this.language,
    required this.belief,
    required this.content,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => <Object?>[
    id,
    date,
    userProfileId,
    language,
    belief,
    content,
    createdAt,
    updatedAt,
  ];
}
