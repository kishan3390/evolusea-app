import 'package:core/domain/general/service/remote_config_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetPrivacyPolicyUrlUseCase {
  static const String _privacyPolicyUrlKey = 'privacy_policy_url';

  final RemoteConfigService _remoteConfigService;

  GetPrivacyPolicyUrlUseCase(this._remoteConfigService);

  Either<FirebaseError, String> call() => _remoteConfigService.getString(_privacyPolicyUrlKey);
}
