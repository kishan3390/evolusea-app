import 'package:core/domain/general/service/remote_config_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:injectable/injectable.dart';
import 'package:version/version.dart';

@injectable
class GetMinAppVersionUseCase {
  static const String _minAppVersionKey = 'min_app_version';

  final RemoteConfigService _remoteConfigService;

  GetMinAppVersionUseCase(this._remoteConfigService);

  Either<FirebaseError, Version> call() => _remoteConfigService.getString(_minAppVersionKey).map(Version.parse);
} 
