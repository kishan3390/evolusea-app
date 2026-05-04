import 'package:core/domain/general/service/remote_config_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetTermsAndConditionsUrlUseCase {
  static const String _termsAndConditionsUrlKey = 'terms_and_conditions_url';

  final RemoteConfigService _remoteConfigService;

  GetTermsAndConditionsUrlUseCase(this._remoteConfigService);

  Either<FirebaseError, String> call() => _remoteConfigService.getString(_termsAndConditionsUrlKey);
}
