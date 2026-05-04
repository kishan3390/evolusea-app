import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/generic_error.dart';
import 'package:f_legal/domain/use_case/get_privacy_policy_url_use_case.dart';
import 'package:f_legal/presentation/page/privacy_policy/cubit/privacy_policy_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class PrivacyPolicyCubit extends DorCubit<PrivacyPolicyState> {
  PrivacyPolicyCubit(GetPrivacyPolicyUrlUseCase getPrivacyPolicyUrlUseCase)
    : super(PrivacyPolicyState(getPrivacyPolicyUrlUseCase().fold(
          (GenericError failure) => null,
          (String value) => value,
        ),
      ),
    );
}
