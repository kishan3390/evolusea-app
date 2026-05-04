import 'dart:async';

import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_firebase_analytics/domain/model/analytics_event.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:d_notes/domain/models/note_quota.dart';
import 'package:d_notes/domain/models/note_quota_wrapper.dart';
import 'package:d_notes/domain/service/note_service.dart';
import 'package:f_notes/presentation/state_management/go_premium_banner_cubit/note_premium_banner_state.dart';
import 'package:injectable/injectable.dart';
import 'package:d_payments/domain/service/payment_service.dart';

@injectable
class NotePremiumBannerCubit extends DorCubit<NotePremiumBannerState> {
  NotePremiumBannerCubit(this._noteService, this._analyticsService, this._paymentService) : super(const NotePremiumBannerStateIdle());

  final NoteService _noteService;
  final AnalyticsService _analyticsService;
  final PaymentService _paymentService;

  NoteQuota? _createNoteQuota;

  StreamSubscription<PaymentEvent>? _paymentEventSubscription;
  StreamSubscription<NoteEvent>? _noteRefreshSubscription;

  void init() {
    checkAccess();
    _noteRefreshSubscription = _noteService.getRefreshStream().listen(
      (NoteEvent event) {
        if (event == NoteEvent.refresh) {
          if (_createNoteQuota?.remaining == 1) {
            emit(const NotePremiumBannerStateIdle());
          }
          checkAccess();
        }
      },
    );
    _paymentEventSubscription = _paymentService.paymentStream.listen(
      (PaymentEvent event) {
        if (event == PaymentEvent.premiumGranted) {
          emit(const NotePremiumBannerStateAccessGranted());
        }
        if (event == PaymentEvent.premiumRevoked) {
          emit(const NotePremiumBannerStateAccessDenied());
        }
      },
    );
  }

  Future<void> checkAccess() async {
    final Either<HttpError, NoteQuotaWrapper> accessResult = await _noteService.getNoteQuota();
    accessResult.fold(
      (HttpError error) => emit(const NotePremiumBannerStateIdle()),
      (NoteQuotaWrapper noteQuotaWrapper) {
        _createNoteQuota = noteQuotaWrapper.create;
        if (noteQuotaWrapper.create.isAllowed) {
          emit(const NotePremiumBannerStateAccessGranted());
        } else {
          unawaited(
            _analyticsService.logEvent(
              event: AnalyticsEventTypes.subscriptionBannerViewed,
              parameters: <String, Object>{
                AnalyticsEventParameterKeys.featureName: AnalyticsEventParameterValues.notes,
              },
            ),
          );
          emit(const NotePremiumBannerStateAccessDenied());
        }
      },
    );
  }

  @override
  Future<void> close() async {
    await _noteRefreshSubscription?.cancel();
    await _paymentEventSubscription?.cancel();
    return super.close();
  }
}
