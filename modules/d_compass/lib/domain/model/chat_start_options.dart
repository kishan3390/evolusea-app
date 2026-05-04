import 'package:equatable/equatable.dart';

class ChatStartOptions extends Equatable {
  final bool isDailyQuoteAvailable;
  final bool isPersonalNoteAvailable;
  final bool isPathItemAvailable;
  final bool isCalendarEventAvailable;

  const ChatStartOptions({
    required this.isDailyQuoteAvailable,
    required this.isPersonalNoteAvailable,
    required this.isPathItemAvailable,
    required this.isCalendarEventAvailable,
  });

  @override
  List<Object?> get props => <Object?>[
    isDailyQuoteAvailable,
    isPersonalNoteAvailable,
    isPathItemAvailable,
    isCalendarEventAvailable,
  ];
}
