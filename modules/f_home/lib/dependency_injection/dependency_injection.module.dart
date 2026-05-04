//@GeneratedMicroModule;FHomePackageModule;package:f_home/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_firebase_analytics/domain/service/analytics_service.dart'
    as _i45;
import 'package:d_notes/domain/service/note_service.dart' as _i36;
import 'package:d_paths/domain/service/path_service.dart' as _i982;
import 'package:d_payments/domain/service/payment_service.dart' as _i912;
import 'package:d_quotes/domain/service/quote_service.dart' as _i40;
import 'package:d_wisdom_stories/domain/service/wisdom_stories_service.dart'
    as _i226;
import 'package:f_home/presentation/page/home_cubit/home_cubit.dart' as _i694;
import 'package:injectable/injectable.dart' as _i526;

class FHomePackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i694.HomeCubit>(() => _i694.HomeCubit(
          gh<_i45.AnalyticsService>(),
          gh<_i40.QuoteService>(),
          gh<_i36.NoteService>(),
          gh<_i982.PathService>(),
          gh<_i226.WisdomStoriesService>(),
          gh<_i912.PaymentService>(),
        ));
  }
}
