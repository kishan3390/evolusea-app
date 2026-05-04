//@GeneratedMicroModule;DQuotesPackageModule;package:d_quotes/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:d_quotes/data/data_source/quotes_api_data_source.dart' as _i984;
import 'package:d_quotes/data/service/pagination/quotes_pagination_service.dart'
    as _i632;
import 'package:d_quotes/data/service/quote_service_impl.dart' as _i704;
import 'package:d_quotes/domain/service/quote_service.dart' as _i40;
import 'package:dio/dio.dart' as _i361;
import 'package:injectable/injectable.dart' as _i526;

class DQuotesPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i984.QuotesApiDataSource>(
        () => _i984.QuotesApiDataSource(gh<_i361.Dio>()));
    gh.lazySingleton<_i40.QuoteService>(
        () => _i704.QuoteServiceImpl(gh<_i984.QuotesApiDataSource>()));
    gh.singleton<_i632.QuotesPaginationService>(
        () => _i632.QuotesPaginationService(gh<_i40.QuoteService>()));
  }
}
