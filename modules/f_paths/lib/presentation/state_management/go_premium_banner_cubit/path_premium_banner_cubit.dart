import 'dart:async';

import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_paths/domain/models/path_quota.dart';
import 'package:d_paths/domain/models/path_quota_wrapper.dart';
import 'package:d_paths/domain/service/path_service.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:f_paths/presentation/state_management/go_premium_banner_cubit/path_premium_banner_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class PathPremiumBannerCubit extends DorCubit<PathPremiumBannerState> {
  PathPremiumBannerCubit(this._pathService, this._analyticsService, this._paymentService)
    : super(const PathPremiumBannerStateIdle());

  final PathService _pathService;
  final AnalyticsService _analyticsService;
  final PaymentService _paymentService;

  PathQuota? _createPathQuota;

  StreamSubscription<PathEvent>? _pathRefreshSubscription;
  StreamSubscription<PaymentEvent>? _paymentEventSubscription;

  void init() {
    checkAccess();
    _pathRefreshSubscription = _pathService.getRefreshStream().listen(
      (PathEvent event) {
        if (event == PathEvent.refresh) {
          if (_createPathQuota?.remaining == 1) {
            emit(const PathPremiumBannerStateIdle());
          }
          checkAccess();
        }
      },
    );
    _paymentEventSubscription = _paymentService.paymentStream.listen(
      (PaymentEvent event) {
        if (event == PaymentEvent.premiumGranted) {
          emit(const PathPremiumBannerStateAccessGranted());
        }
        if (event == PaymentEvent.premiumRevoked) {
          emit(const PathPremiumBannerStateAccessDenied());
        }
      },
    );
  }

  Future<void> checkAccess() async {
    final Either<HttpError, PathQuotaWrapper> accessResult = await _pathService.getPathQuota();
    accessResult.fold(
      (HttpError error) => emit(const PathPremiumBannerStateIdle()),
      (PathQuotaWrapper pathQuotaWrapper) {
        _createPathQuota = pathQuotaWrapper.create;
        if (pathQuotaWrapper.create.isAllowed) {
          emit(const PathPremiumBannerStateAccessGranted());
        } else {
          unawaited(
            _analyticsService.logEvent(
              event: AnalyticsEventTypes.subscriptionBannerViewed,
              parameters: <String, Object>{
                AnalyticsEventParameterKeys.featureName: AnalyticsEventParameterValues.paths,
              },
            ),
          );
          emit(const PathPremiumBannerStateAccessDenied());
        }
      },
    );
  }

  @override
  Future<void> close() async {
    await _pathRefreshSubscription?.cancel();
    await _paymentEventSubscription?.cancel();
    return super.close();
  }
}
