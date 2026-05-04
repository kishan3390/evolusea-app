import 'dart:convert';

import 'package:fimber_io/fimber_io.dart';

class Envs {
  const Envs();

  /// Returns the base API URL from the environment variable `BASE_API_URL`.
  String get baseApiUrl => const String.fromEnvironment('BASE_API_URL');

  /// Returns a list of allowed domains from the environment variable `ALLOWED_DOMAINS`,
  /// splitting the string by the `|` character.
  List<String> get allowedDomains => const String.fromEnvironment('ALLOWED_DOMAINS').split('|').toList(growable: false);

  /// Returns a map of feature flag overrides from the environment variable `FEATURE_FLAGS`.
  /// The value is expected to be a JSON string representing a map of feature flags.
  Map<String, bool> get featureFlagsOverrides {
    const String featureFlags = String.fromEnvironment('FEATURE_FLAGS');
    if (featureFlags.isEmpty) {
      return <String, bool>{};
    }

    late final Map<String, dynamic> json;
    try {
      json = jsonDecode(featureFlags) as Map<String, dynamic>;
    } catch (e, st) {
      Fimber.w('Invalid JSON format for FEATURE_FLAGS: $featureFlags', ex: e, stacktrace: st);
      return <String, bool>{};
    }

    /// Remove entries where the value is not a bool, as only bools are allowed
    json.removeWhere((_, dynamic value) => value is! bool);
    return json.map(
      (String key, dynamic value) => MapEntry<String, bool>(key, value as bool),
    );
  }

  String get purchasesAndroidApiKey => const String.fromEnvironment('PURCHASES_ANDROID_API_KEY');

  String get purchasesIosApiKey => const String.fromEnvironment('PURCHASES_IOS_API_KEY');

  String get purchasesTestStoreApiKey => const String.fromEnvironment('PURCHASES_TEST_STORE_API_KEY');
}
