import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:url_launcher/url_launcher.dart' as url_launcher;

@LazySingleton()
class GeneralService {
  Future<bool> launchUrlInExternalBrowser({required String url}) => url_launcher.launchUrl(
        Uri.parse(url),
        mode: url_launcher.LaunchMode.externalApplication,
      );

  int get currentTimestamp => FlutterTimeline.now;
}
