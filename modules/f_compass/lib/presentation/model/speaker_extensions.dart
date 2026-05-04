import 'package:d_compass/domain/model/speaker.dart';

extension SpeakerExtensions on Speaker {
  String analyticsRole() => switch (this) {
    Speaker.user => 'user',
    Speaker.system => 'ai',
  };
}
