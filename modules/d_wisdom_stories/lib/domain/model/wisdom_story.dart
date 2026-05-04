import 'package:core/domain/enums/time_to_read.dart';
import 'package:equatable/equatable.dart';

class WisdomStory extends Equatable {
  final String id;
  final String title;
  final String imageUrl;
  final TimeToRead timeToRead;
  final bool isFree;

  const WisdomStory({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.timeToRead,
    required this.isFree,
  });

  @override
  List<Object> get props => <Object>[id, title, imageUrl, timeToRead, isFree];
}
