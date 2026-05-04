import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:f_legal/domain/use_case/get_terms_and_conditions_url_use_case.dart';
import 'package:f_legal/presentation/page/terms_and_conditions/cubit/terms_and_conditions_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class TermsAndConditionsCubit extends DorCubit<TermsAndConditionsState> {
  TermsAndConditionsCubit(GetTermsAndConditionsUrlUseCase getTermsAndConditionsUrlUseCase)
    : super(TermsAndConditionsState(getTermsAndConditionsUrlUseCase().fold(
          (FirebaseError failure) => null,
          (String value) => value,
        ),
      ),
    );
}
