import 'package:core/domain/general/service/general_service.dart';
import 'package:injectable/injectable.dart';

const int emailResendTimeInSeconds = 180;

@LazySingleton()
class ResendEmailTimeDataSource {
  final GeneralService _generalService;

  ResendEmailTimeDataSource(this._generalService);

  int? _emailSentTimestamp;

  void setEmailSentTimestamp(int timestamp) => _emailSentTimestamp = timestamp;

  int getEmailSentTimestamp() => _emailSentTimestamp ??= _generalService.currentTimestamp;

  Duration getRemainingTimeToResendEmail() {
    if (_emailSentTimestamp == null) {
      return Duration.zero;
    }

    final int elapsedTime = _generalService.currentTimestamp - getEmailSentTimestamp();
    final int elapsedTimeInSeconds = Duration(microseconds: elapsedTime).inSeconds;
    final int remainingTimeInSeconds = emailResendTimeInSeconds - elapsedTimeInSeconds;

    return remainingTimeInSeconds > 0 ? Duration(seconds: remainingTimeInSeconds) : Duration.zero;
  }
}
