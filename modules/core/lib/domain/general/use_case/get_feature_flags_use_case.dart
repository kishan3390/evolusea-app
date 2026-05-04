import 'dart:convert';

import 'package:core/domain/general/service/remote_config_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/generic_error.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetFeatureFlagsUseCase {
  static const String _featureFlagsKey = 'feature_flags';

  final RemoteConfigService _remoteConfigService;

  GetFeatureFlagsUseCase(this._remoteConfigService);

  Either<GenericError, Map<String, dynamic>> call() => _remoteConfigService
      .getString(_featureFlagsKey)
      .map((String jsonString) => jsonDecode(jsonString) as Map<String, dynamic>);
}
