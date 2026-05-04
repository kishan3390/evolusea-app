import 'package:core/domain/general/service/remote_config_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetGooglePlayPageIdUseCase {
  static const String _googlePlayPageIdKey = 'google_play_page_id';

  final RemoteConfigService _remoteConfigService;

  GetGooglePlayPageIdUseCase(this._remoteConfigService);

  Either<FirebaseError, String> call() => _remoteConfigService.getString(_googlePlayPageIdKey);
}
