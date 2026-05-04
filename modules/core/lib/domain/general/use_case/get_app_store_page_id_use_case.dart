import 'package:core/domain/general/service/remote_config_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAppStorePageIdUseCase {
  static const String _appStorePageIdKey = 'app_store_page_id';

  final RemoteConfigService _remoteConfigService;

  GetAppStorePageIdUseCase(this._remoteConfigService);

  Either<FirebaseError, String> call() => _remoteConfigService.getString(_appStorePageIdKey);
}
