//@GeneratedMicroModule;FCompassPackageModule;package:f_compass/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_compass/domain/service/chat_service.dart' as _i1016;
import 'package:d_firebase_analytics/domain/service/analytics_service.dart'
    as _i45;
import 'package:d_notes/data/service/notes_pagination/notes_pagination_service.dart'
    as _i365;
import 'package:d_notes/domain/service/note_service.dart' as _i36;
import 'package:d_paths/domain/service/path_service.dart' as _i982;
import 'package:d_paths/domain/service/paths_pagination/paths_pagination_service.dart'
    as _i659;
import 'package:d_quotes/domain/service/quote_service.dart' as _i40;
import 'package:f_compass/presentation/page/chat/cubit/chat_cubit.dart'
    as _i904;
import 'package:f_compass/presentation/page/select_notes/cubit/select_notes_cubit.dart'
    as _i687;
import 'package:f_compass/presentation/page/select_paths/cubit/select_paths_cubit.dart'
    as _i234;
import 'package:f_compass/presentation/page/select_topic/cubit/select_topic_cubit.dart'
    as _i473;
import 'package:f_compass/presentation/widgets/compass_fab/cubit/compass_fab_cubit.dart'
    as _i873;
import 'package:injectable/injectable.dart' as _i526;

class FCompassPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i234.SelectPathsCubit>(
        () => _i234.SelectPathsCubit(gh<_i659.PathsPaginationService>()));
    gh.factory<_i873.CompassFabCubit>(() => _i873.CompassFabCubit(
          gh<_i1016.ChatService>(),
          gh<_i45.AnalyticsService>(),
        ));
    gh.factory<_i687.SelectNotesCubit>(
        () => _i687.SelectNotesCubit(gh<_i365.NotesPaginationService>()));
    gh.factory<_i904.ChatCubit>(() => _i904.ChatCubit(
          gh<_i1016.ChatService>(),
          gh<_i45.AnalyticsService>(),
        ));
    gh.factory<_i473.SelectTopicCubit>(() => _i473.SelectTopicCubit(
          gh<_i1016.ChatService>(),
          gh<_i45.AnalyticsService>(),
          gh<_i36.NoteService>(),
          gh<_i982.PathService>(),
          gh<_i40.QuoteService>(),
        ));
  }
}
