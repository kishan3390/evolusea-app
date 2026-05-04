//@GeneratedMicroModule;FVisionBoardsPackageModule;package:f_vision_boards/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_firebase_analytics/domain/service/analytics_service.dart'
    as _i45;
import 'package:d_notes/data/service/notes_pagination/notes_pagination_service.dart'
    as _i365;
import 'package:d_notes/domain/service/note_service.dart' as _i36;
import 'package:d_paths/domain/service/path_service.dart' as _i982;
import 'package:d_paths/domain/service/paths_pagination/paths_pagination_service.dart'
    as _i659;
import 'package:d_payments/domain/service/payment_service.dart' as _i912;
import 'package:d_vision_boards/data/service/vision_boards_pagination/vision_boards_pagination_service.dart'
    as _i249;
import 'package:d_vision_boards/domain/service/vision_boards_service.dart'
    as _i778;
import 'package:d_wisdom_stories/data/service/pagination/wisdom_stories_pagination_service.dart'
    as _i784;
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_cubit.dart'
    as _i577;
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/cubit/add_new_vision_board_form_cubit.dart'
    as _i142;
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/widgets/select_multiple_notes/cubit/select_multiple_notes_cubit.dart'
    as _i631;
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/widgets/select_multiple_paths/cubit/select_multiple_paths_cubit.dart'
    as _i643;
import 'package:f_vision_boards/presentation/pages/add_new_vision_board_page/widgets/select_multiple_wisdom_stories/cubit/select_multiple_wisdom_stories_cubit.dart'
    as _i875;
import 'package:f_vision_boards/presentation/pages/vision_board_details_page/cubit/vision_board_details_cubit.dart'
    as _i866;
import 'package:f_vision_boards/presentation/pages/vision_boards_page/cubit/vision_boards_cubit.dart'
    as _i928;
import 'package:f_vision_boards/presentation/state_management/go_premium_banner_cubit/vision_board_premium_banner_cubit.dart'
    as _i912;
import 'package:injectable/injectable.dart' as _i526;

class FVisionBoardsPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i866.VisionBoardDetailsCubit>(
        () => _i866.VisionBoardDetailsCubit(
              gh<_i45.AnalyticsService>(),
              gh<_i778.VisionBoardsService>(),
              gh<_i36.NoteService>(),
              gh<_i982.PathService>(),
            ));
    gh.factory<_i142.AddNewVisionBoardFormCubit>(
        () => _i142.AddNewVisionBoardFormCubit(gh<_i45.AnalyticsService>()));
    gh.factory<_i912.VisionBoardPremiumBannerCubit>(
        () => _i912.VisionBoardPremiumBannerCubit(
              gh<_i778.VisionBoardsService>(),
              gh<_i45.AnalyticsService>(),
              gh<_i912.PaymentService>(),
            ));
    gh.factory<_i577.AddNewVisionBoardCubit>(() => _i577.AddNewVisionBoardCubit(
          gh<_i45.AnalyticsService>(),
          gh<_i778.VisionBoardsService>(),
        ));
    gh.factory<_i875.SelectMultipleWisdomStoriesCubit>(
        () => _i875.SelectMultipleWisdomStoriesCubit(
              gh<_i784.WisdomStoriesPaginationService>(),
              gh<_i45.AnalyticsService>(),
            ));
    gh.factory<_i631.SelectMultipleNotesCubit>(
        () => _i631.SelectMultipleNotesCubit(
              gh<_i365.NotesPaginationService>(),
              gh<_i45.AnalyticsService>(),
            ));
    gh.factory<_i928.VisionBoardsCubit>(() => _i928.VisionBoardsCubit(
          gh<_i249.VisionBoardsPaginationService>(),
          gh<_i778.VisionBoardsService>(),
        ));
    gh.factory<_i643.SelectMultiplePathsCubit>(
        () => _i643.SelectMultiplePathsCubit(
              gh<_i659.PathsPaginationService>(),
              gh<_i45.AnalyticsService>(),
            ));
  }
}
