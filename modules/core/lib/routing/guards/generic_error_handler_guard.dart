import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/routing/guards/route_guard.dart';
import 'package:core/routing/utils/route_definition.dart';
import 'package:go_router/go_router.dart';

class GenericErrorHandlerGuard extends RouteGuard {
  final GenericErrorHandler _genericErrorHandler = getIt<GenericErrorHandler>();

  @override
  Future<RouteDefinition?> call(GoRouterState state) async {
    _genericErrorHandler.registerLocation(state.matchedLocation);
    return null;
  }
}
