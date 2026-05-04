import 'package:core/domain/enums/time_to_read.dart';
import 'package:equatable/equatable.dart';

class WisdomStoryDetail extends Equatable {
  final String id;
  final String title;
  final String imageUrl;
  final TimeToRead timeToRead;
  final bool isFree;
  final String content;

  const WisdomStoryDetail({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.timeToRead,
    required this.isFree,
    required this.content,
  });

  @override
  List<Object> get props => <Object>[
    id,
    title,
    imageUrl,
    timeToRead,
    isFree,
    content,
  ];
}
