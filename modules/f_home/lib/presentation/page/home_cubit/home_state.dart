import 'package:d_notes/domain/models/note.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_quotes/domain/model/daily_quote.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:equatable/equatable.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => <Object?>[];
}

class HomeStateLoading extends HomeState {
  const HomeStateLoading();
}

class HomeStateError extends HomeState {
  const HomeStateError();
}

class HomeStateLoaded extends HomeState {
  final DailyQuote? quote;
  final List<Note> notes;
  final List<UserPath> paths;
  final List<WisdomStory> wisdomStories;
  final bool isPremium;

  const HomeStateLoaded({
    required this.quote,
    required this.notes,
    required this.paths,
    required this.wisdomStories,
    required this.isPremium,
  }) : super();

  @override
  List<Object?> get props => <Object?>[quote, notes, paths, wisdomStories, isPremium];
}
