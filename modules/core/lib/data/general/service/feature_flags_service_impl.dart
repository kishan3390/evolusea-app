import 'package:core/domain/env/model/envs.dart';
import 'package:core/domain/general/service/feature_flags_service.dart';
import 'package:core/domain/general/use_case/get_feature_flags_use_case.dart';
import 'package:core/utils/error_handling/generic_error.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: FeatureFlagsService)
class FeatureFlagsServiceImpl implements FeatureFlagsService {
  final Envs _envs;
  final GetFeatureFlagsUseCase _getFeatureFlagsUseCase;

  FeatureFlagsServiceImpl(
    this._envs,
    this._getFeatureFlagsUseCase,
  );

  Map<String, bool>? _featureFlags;

  @override
  Map<String, bool> get featureFlags {
    if (_featureFlags != null) {
      return _featureFlags!;
    }

    final Map<String, bool> remoteConfigFeatureFlags = _convertMapValuesToBool(
      _getFeatureFlagsUseCase().fold(
        (GenericError failure) => <String, bool>{},
        (Map<String, dynamic> map) => map,
      ),
    );
    final Map<String, bool> mergedFeatureFlags = <String, bool>{
      ...remoteConfigFeatureFlags,
      ..._envs.featureFlagsOverrides,
    };

    _featureFlags = mergedFeatureFlags;

    return mergedFeatureFlags;
  }

  Map<String, bool> _convertMapValuesToBool(Map<String, dynamic> map) =>
      map.map((String key, dynamic value) => MapEntry<String, bool>(key, value as bool));

  @override
  void setValueForFeatureFlag(String key, bool value) => _featureFlags?[key] = value;
}
