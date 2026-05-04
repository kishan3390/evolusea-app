import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';

abstract class RemoteConfigService {
  Either<FirebaseError, bool> getBool(String key);

  Either<FirebaseError, String> getString(String key);

  Either<FirebaseError, int> getInt(String key);

  Either<FirebaseError, double> getDouble(String key);

  Stream<RemoteConfigUpdate> get remoteConfigUpdateStream;
}
