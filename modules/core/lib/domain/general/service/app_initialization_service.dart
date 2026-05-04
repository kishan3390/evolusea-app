import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';

abstract class AppInitializationService {
  Future<Either<FirebaseError, void>> init();

  Future<Either<FirebaseError, void>> fetchAndActivate();
}
