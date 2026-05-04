//@GeneratedMicroModule;DesignSystemPackageModule;package:design_system/dependency_injection/dependency_injection.module.dart
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _i687;

import 'package:core/domain/env/model/envs.dart' as _i937;
import 'package:core/domain/general/service/clipboard_service.dart' as _i128;
import 'package:core/domain/general/service/general_service.dart' as _i740;
import 'package:core/domain/general/service/theme_service.dart' as _i1014;
import 'package:design_system/presentation/theme_provider/theme_provider.dart'
    as _i751;
import 'package:design_system/presentation/widgets/webview/cubit/webview_cubit.dart'
    as _i59;
import 'package:injectable/injectable.dart' as _i526;

class DesignSystemPackageModule extends _i526.MicroPackageModule {
// initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.factory<_i59.WebViewCubit>(() => _i59.WebViewCubit(
          gh<_i740.GeneralService>(),
          gh<_i128.ClipboardService>(),
          gh<_i937.Envs>(),
        ));
    gh.lazySingleton<_i751.ThemeProvider>(
        () => _i751.ThemeProvider(gh<_i1014.ThemeService>()));
  }
}
