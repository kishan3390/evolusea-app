import 'package:core/data/general/data_source/firebase_remote_config_data_source.dart';
import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/app_initialization_service.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:core/utils/initializable.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:injectable/injectable.dart';

const String errorHandlerLogTag = 'app_initialization_service_impl';

@Injectable(as: AppInitializationService)
class AppInitializationServiceImpl with AsyncInitializableMixin implements AppInitializationService {
  final FirebaseRemoteConfigDataSource _firebaseRemoteConfigDataSource;

  AppInitializationServiceImpl(this._firebaseRemoteConfigDataSource);

  @override
  Future<Either<FirebaseError, void>> init() async {
    try {
      await _firebaseRemoteConfigDataSource.init();
      await super.init();
      return const Success<FirebaseError, void>(null);
    } on FirebaseException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        tag: errorHandlerLogTag,
        message: 'Error during app initialization',
      );

      return Failure<FirebaseError, void>(FirebaseError(message: e.message ?? 'Firebase ${e.plugin} error'));
    }
  }

  @override
  Future<Either<FirebaseError, void>> fetchAndActivate() async {
    try {
      await _firebaseRemoteConfigDataSource.fetchAndActivate();
      return const Success<FirebaseError, void>(null);
    } on FirebaseException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        tag: errorHandlerLogTag,
        message: 'Error during fetch and activate',
      );

      return Failure<FirebaseError, void>(FirebaseError(message: e.message ?? 'Firebase ${e.plugin} error'));
    }
  }
}
