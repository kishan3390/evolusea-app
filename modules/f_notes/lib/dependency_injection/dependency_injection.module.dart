//@GeneratedMicroModule;FNotesPackageModule;package:f_notes/dependency_injection/dependency_injection.module.dart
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
import 'package:d_payments/domain/service/payment_service.dart' as _i912;
import 'package:f_notes/presentation/pages/add_new_note_page/cubit/add_new_note_cubit.dart'
    as _i770;
import 'package:f_notes/presentation/pages/add_new_note_page/cubit/add_new_note_form_cubit.dart'
    as _i130;
import 'package:f_notes/presentation/pages/note_details_page/cubit/note_details_cubit.dart'
    as _i852;
import 'package:f_notes/presentation/state_management/go_premium_banner_cubit/note_premium_banner_cubit.dart'
    as _i1064;
import 'package:f_notes/presentation/widgets/notes_tab/cubit/notes_tab_cubit.dart'
    as _i920;
import 'package:injectable/injectable.dart' as _i526;

class FNotesPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i130.AddNewNoteFormCubit>(() => _i130.AddNewNoteFormCubit());
    gh.factory<_i920.NotesTabCubit>(() => _i920.NotesTabCubit(
          gh<_i365.NotesPaginationService>(),
          gh<_i36.NoteService>(),
          gh<_i45.AnalyticsService>(),
        ));
    gh.factory<_i1064.NotePremiumBannerCubit>(
        () => _i1064.NotePremiumBannerCubit(
              gh<_i36.NoteService>(),
              gh<_i45.AnalyticsService>(),
              gh<_i912.PaymentService>(),
            ));
    gh.factory<_i852.NoteDetailsCubit>(() => _i852.NoteDetailsCubit(
          gh<_i45.AnalyticsService>(),
          gh<_i36.NoteService>(),
        ));
    gh.factory<_i770.AddNewNoteCubit>(() => _i770.AddNewNoteCubit(
          gh<_i45.AnalyticsService>(),
          gh<_i36.NoteService>(),
        ));
  }
}
