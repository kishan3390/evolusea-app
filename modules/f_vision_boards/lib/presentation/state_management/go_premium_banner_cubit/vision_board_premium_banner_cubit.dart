import 'dart:async';

import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_payments/domain/service/payment_service.dart';
import 'package:d_vision_boards/domain/models/vision_board_quota.dart';
import 'package:d_vision_boards/domain/models/vision_board_quota_wrapper.dart';
import 'package:d_vision_boards/domain/service/vision_boards_service.dart';
import 'package:f_vision_boards/presentation/state_management/go_premium_banner_cubit/vision_board_premium_banner_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class VisionBoardPremiumBannerCubit extends DorCubit<VisionBoardPremiumBannerState> {
  VisionBoardPremiumBannerCubit(this._visionBoardsService, this._analyticsService, this._paymentService)
    : super(const VisionBoardPremiumBannerStateIdle());

  final VisionBoardsService _visionBoardsService;
  final AnalyticsService _analyticsService;
  final PaymentService _paymentService;

  VisionBoardQuota? _createVisionBoardQuota;

  StreamSubscription<PaymentEvent>? _paymentEventSubscription;
  StreamSubscription<VisionBoardEvent>? _visionBoardRefreshSubscription;

  void init() {
    checkAccess();
    _visionBoardRefreshSubscription = _visionBoardsService.getRefreshStream().listen(
      (VisionBoardEvent event) {
        if (event == VisionBoardEvent.refresh) {
          if (_createVisionBoardQuota?.remaining == 1) {
            emit(const VisionBoardPremiumBannerStateIdle());
          }
          checkAccess();
        }
      },
    );
    _paymentEventSubscription = _paymentService.paymentStream.listen(
      (PaymentEvent event) {
        if (event == PaymentEvent.premiumGranted) {
          emit(const VisionBoardPremiumBannerStateAccessGranted());
        }
        if (event == PaymentEvent.premiumRevoked) {
          emit(const VisionBoardPremiumBannerStateAccessDenied());
        }
      },
    );
  }

  Future<void> checkAccess() async {
    final Either<HttpError, VisionBoardQuotaWrapper> accessResult = await _visionBoardsService.getVisionBoardQuota();
    accessResult.fold(
      (HttpError error) => emit(const VisionBoardPremiumBannerStateIdle()),
      (VisionBoardQuotaWrapper visionBoardQuotaWrapper) {
        _createVisionBoardQuota = visionBoardQuotaWrapper.create;
        if (visionBoardQuotaWrapper.create.isAllowed) {
          emit(const VisionBoardPremiumBannerStateAccessGranted());
        } else {
          unawaited(
            _analyticsService.logEvent(
              event: AnalyticsEventTypes.subscriptionBannerViewed,
              parameters: <String, Object>{
                AnalyticsEventParameterKeys.featureName: AnalyticsEventParameterValues.visionBoards,
              },
            ),
          );
          emit(const VisionBoardPremiumBannerStateAccessDenied());
        }
      },
    );
  }

  @override
  Future<void> close() async {
    await _visionBoardRefreshSubscription?.cancel();
    await _paymentEventSubscription?.cancel();
    return super.close();
  }
}
