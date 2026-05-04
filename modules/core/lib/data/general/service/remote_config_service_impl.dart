import 'package:core/data/general/data_source/firebase_remote_config_data_source.dart';
import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/domain/general/service/remote_config_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:injectable/injectable.dart';

const String errorHandlerLogTag = 'remote_config_service_impl';

@Singleton(as: RemoteConfigService)
class RemoteConfigServiceImpl implements RemoteConfigService {
  final FirebaseRemoteConfigDataSource _firebaseRemoteConfigDataSource;

  const RemoteConfigServiceImpl(this._firebaseRemoteConfigDataSource);

  @override
  Either<FirebaseError, bool> getBool(String key) {
    try {
      return Success<FirebaseError, bool>(_firebaseRemoteConfigDataSource.getBool(key));
    } on FirebaseException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        tag: errorHandlerLogTag,
        message: 'Error during get bool',
      );

      return Failure<FirebaseError, bool>(FirebaseError(message: e.message ?? 'Firebase ${e.plugin} error'));
    }
  }

  @override
  Either<FirebaseError, String> getString(String key) {
    try {
      return Success<FirebaseError, String>(_firebaseRemoteConfigDataSource.getString(key));
    } on FirebaseException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        tag: errorHandlerLogTag,
        message: 'Error during get string',
      );

      return Failure<FirebaseError, String>(FirebaseError(message: e.message ?? 'Firebase ${e.plugin} error'));
    }
  }

  @override
  Either<FirebaseError, int> getInt(String key) {
    try {
      return Success<FirebaseError, int>(_firebaseRemoteConfigDataSource.getInt(key));
    } on FirebaseException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st, tag: errorHandlerLogTag, message: 'Error during get int');

      return Failure<FirebaseError, int>(FirebaseError(message: e.message ?? 'Firebase ${e.plugin} error'));
    }
  }

  @override
  Either<FirebaseError, double> getDouble(String key) {
    try {
      return Success<FirebaseError, double>(_firebaseRemoteConfigDataSource.getDouble(key));
    } on FirebaseException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        tag: errorHandlerLogTag,
        message: 'Error during get double',
      );

      return Failure<FirebaseError, double>(FirebaseError(message: e.message ?? 'Firebase ${e.plugin} error'));
    }
  }

  @override
  Stream<RemoteConfigUpdate> get remoteConfigUpdateStream => _firebaseRemoteConfigDataSource.remoteConfigUpdateStream;
}
