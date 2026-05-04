import 'package:fimber_io/fimber_io.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class DorBloc<Event, State> extends Bloc<Event, State> {
  DorBloc(super.state);

  @override
  void emit(State state) {
    if (isClosed) {
      Fimber.w('Tried to call emit on a closed $runtimeType bloc.');
      return;
    } else {
      // ignore: invalid_use_of_visible_for_testing_member
      super.emit(state);
    }
  }

  @override
  void add(Event event) {
    if (isClosed) {
      Fimber.w('Tried to call add on a closed $runtimeType bloc.');
      return;
    } else {
      super.add(event);
    }
  }
}
