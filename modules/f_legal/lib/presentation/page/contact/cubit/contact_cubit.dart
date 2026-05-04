import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:f_legal/domain/use_case/get_contact_url_use_case.dart';
import 'package:f_legal/presentation/page/contact/cubit/contact_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ContactCubit extends DorCubit<ContactState> {
  ContactCubit(GetContactUrlUseCase getContactUrlUseCase)
    : super(ContactState(getContactUrlUseCase().fold(
          (FirebaseError failure) => '',
          (String value) => value,
        ),
      ),
    );
}
