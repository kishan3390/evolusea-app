import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:d_firebase_authentication/domain/auth/service/auth_service.dart';
import 'package:d_firebase_authentication/domain/auth/use_case/logout_use_case.dart';
import 'package:injectable/injectable.dart';

@injectable
class GenericErrorPageCubit extends DorCubit<GenericErrorPageState> {
  final Connectivity _connectivity;
  final AuthService _authService;
  final LogoutUseCase _logOutUseCase;

  GenericErrorPageCubit(
    this._connectivity,
    this._authService,
    this._logOutUseCase,
  ) : super(const GenericErrorPageDefaultState());

  Future<void> init() async {
    final bool noInternet = (await _connectivity.checkConnectivity()).contains(ConnectivityResult.none);
    if (noInternet) {
      emit(const GenericErrorPageNoInternetState());
    } else if (_authService.currentUser != null) {
      emit(const GenericErrorPageLoggedInState());
    } else {
      emit(const GenericErrorPageDefaultState());
    }
  }

  Future<void> logout() => _logOutUseCase();
}

sealed class GenericErrorPageState {
  const GenericErrorPageState();
}

class GenericErrorPageDefaultState extends GenericErrorPageState {
  const GenericErrorPageDefaultState();
}

class GenericErrorPageNoInternetState extends GenericErrorPageState {
  const GenericErrorPageNoInternetState();
}

class GenericErrorPageLoggedInState extends GenericErrorPageState {
  const GenericErrorPageLoggedInState();
}
