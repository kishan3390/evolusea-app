import 'package:injectable/injectable.dart';

const Environment staging = Environment(StagingEnvironment.staging);

extension StagingEnvironment on Environment {
  static const String staging = 'staging';
}
