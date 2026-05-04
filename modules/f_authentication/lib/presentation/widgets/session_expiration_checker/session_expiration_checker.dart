import 'package:core/utils/do_nothing.dart';
import 'package:core/utils/hooks/use_once.dart';
import 'package:core/utils/navigation_callback.dart';
import 'package:f_authentication/presentation/widgets/session_expiration_checker/cubit/session_expiration_checker_cubit.dart';
import 'package:f_authentication/presentation/widgets/session_expiration_checker/cubit/session_expiration_checker_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooked_bloc/hooked_bloc.dart';

class SessionExpirationChecker extends HookWidget {
  final NavigationCallback onUnauthenticated;
  final NavigationCallback onAuthenticated;

  final Widget child;

  const SessionExpirationChecker({
    required this.child,
    required this.onUnauthenticated,
    required this.onAuthenticated,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final SessionExpirationCheckerCubit cubit = useBloc<SessionExpirationCheckerCubit>();
    final ValueNotifier<SessionExpirationCheckerState?> previousState = useState<SessionExpirationCheckerState?>(null);
    useBlocListener(cubit, (SessionExpirationCheckerCubit cubit, SessionExpirationCheckerState state, BuildContext context) {
      _listener(state, previousState.value, context);
      previousState.value = state;
    });
    useOnce(cubit.init);

    return child;
  }

  void _listener(SessionExpirationCheckerState state, SessionExpirationCheckerState? previousState, BuildContext context) =>
      switch (state) {
        SessionExpirationCheckerUnauthenticatedState() when previousState is SessionExpirationCheckerAuthenticatedState =>
          onUnauthenticated(context),
        SessionExpirationCheckerAuthenticatedState() => onAuthenticated(context),
        _ => doNothing(),
      };
}
