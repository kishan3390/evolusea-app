import 'package:core/domain/general/service/general_service.dart';
import 'package:d_firebase_authentication/data/auth/data_source/resend_email_time_data_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'resend_email_time_data_source_test.mocks.dart';

@GenerateMocks(<Type>[GeneralService])
void main() {
  late GeneralService generalService;

  late ResendEmailTimeDataSource dataSource;

  final DateTime dateTime = DateTime(2025, 1, 1, 13, 30);
  final int currentTimestamp = dateTime.microsecondsSinceEpoch;

  setUp(() {
    generalService = MockGeneralService();

    dataSource = ResendEmailTimeDataSource(generalService);

    when(generalService.currentTimestamp).thenReturn(currentTimestamp);
  });

  test('setEmailSentTimestamp stores the timestamp', () {
    dataSource.setEmailSentTimestamp(currentTimestamp);
    expect(dataSource.getEmailSentTimestamp(), currentTimestamp);
  });

  test('getEmailSentTimestamp returns current timestamp if not set', () {
    expect(dataSource.getEmailSentTimestamp(), currentTimestamp);
  });

  group('getRemainingTimeToResendEmail', () {
    test('returns full time initially', () {
      dataSource.setEmailSentTimestamp(currentTimestamp);
      expect(dataSource.getRemainingTimeToResendEmail(), const Duration(seconds: emailResendTimeInSeconds));
    });

    test('returns reduced time as time passes', () {
      final int timestampInFuture = dateTime.add(const Duration(seconds: 100)).microsecondsSinceEpoch;
      when(generalService.currentTimestamp).thenReturn(timestampInFuture);
      dataSource.setEmailSentTimestamp(currentTimestamp);
      expect(dataSource.getRemainingTimeToResendEmail(), const Duration(seconds: 80));
    });

    test('returns Duration.zero when time exceeds resend limit', () {
      final int timestampInFuture = dateTime
          .add(const Duration(seconds: emailResendTimeInSeconds + 1))
          .microsecondsSinceEpoch;
      when(generalService.currentTimestamp).thenReturn(timestampInFuture);
      dataSource.setEmailSentTimestamp(currentTimestamp);
      expect(dataSource.getRemainingTimeToResendEmail(), Duration.zero);
    });
  });
}
