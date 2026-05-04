import 'package:core/domain/env/model/envs.dart';
import 'package:core/utils/staging_environment.dart';
import 'package:injectable/injectable.dart';

@module
abstract class EnvsModule {
  @lazySingleton
  @dev
  @staging
  @prod
  Envs get envs => const Envs();
}
