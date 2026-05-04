abstract class FeatureFlagsService {
  Map<String, bool> get featureFlags;

  void setValueForFeatureFlag(String key, bool value);
}
