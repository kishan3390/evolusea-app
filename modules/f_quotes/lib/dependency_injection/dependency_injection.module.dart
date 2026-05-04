//@GeneratedMicroModule;FQuotesPackageModule;package:f_quotes/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_quotes/data/service/pagination/quotes_pagination_service.dart'
    as _i632;
import 'package:f_quotes/presentation/pages/quotes_list/cubit/quotes_list_cubit.dart'
    as _i1066;
import 'package:injectable/injectable.dart' as _i526;

class FQuotesPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i1066.QuotesListCubit>(
        () => _i1066.QuotesListCubit(gh<_i632.QuotesPaginationService>()));
  }
}
