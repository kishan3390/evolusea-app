import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:version/version.dart';

abstract class AppInfoService {
  Version get appVersion;
  String get buildNumber;
  Future<Either<OpenStoreError, void>> launchStorePage();
}
