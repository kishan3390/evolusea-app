import 'package:core/presentation/general/feature_flags/feature_flag_cubit.dart';
import 'package:injectable/injectable.dart';

const String _socialSignInFeatureFlagKey = 'socialSignIn';

@injectable
class SocialSignInFeatureFlagCubit extends FeatureFlagCubit {
  SocialSignInFeatureFlagCubit(super._featureFlagsService, super._remoteConfigService);

  @override
  String get featureFlagKey => _socialSignInFeatureFlagKey;
}
