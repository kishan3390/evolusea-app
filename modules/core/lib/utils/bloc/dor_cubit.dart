import 'package:fimber_io/fimber_io.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class DorCubit<State> extends BlocBase<State> {
  DorCubit(super.state);

  @override
  void emit(State state) {
    if (isClosed) {
      Fimber.w('Tried to call emit on a closed $runtimeType cubit.');
      return;
    } else {
      super.emit(state);
    }
  }
}
