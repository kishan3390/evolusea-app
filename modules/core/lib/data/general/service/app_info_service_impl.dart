import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/app_info_service.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/domain/general/use_case/get_app_store_page_id_use_case.dart';
import 'package:core/domain/general/use_case/get_google_play_page_id_use_case.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:injectable/injectable.dart';
import 'package:open_store/open_store.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:version/version.dart';

const String errorHandlerLogTag = 'app_info_service_impl';

@Singleton(as: AppInfoService)
class AppInfoServiceImpl implements AppInfoService {
  final PackageInfo _packageInfo;
  final GetAppStorePageIdUseCase _getAppStorePageIdUseCase;
  final GetGooglePlayPageIdUseCase _getGooglePlayPageIdUseCase;

  const AppInfoServiceImpl(
    this._packageInfo,
    this._getAppStorePageIdUseCase,
    this._getGooglePlayPageIdUseCase,
  );

  @override
  Version get appVersion => Version.parse(_packageInfo.version);

  @override
  String get buildNumber => _packageInfo.buildNumber;

  @override
  Future<Either<OpenStoreError, void>> launchStorePage() async {
    try {
      final String? appStorePageId = _getAppStorePageIdUseCase().fold(
        (FirebaseError failure) => null,
        (String value) => value,
      );
      final String? googlePlayPageId = _getGooglePlayPageIdUseCase().fold(
        (FirebaseError failure) => null,
        (String value) => value,
      );
      await OpenStore.instance.open(appStoreId: appStorePageId, androidAppBundleId: googlePlayPageId);
      return const Success<OpenStoreError, void>(null);
    } on OpenStoreException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(
        e,
        st,
        tag: errorHandlerLogTag,
        message: 'Error during launch store page',
      );

      return Failure<OpenStoreError, void>(OpenStoreError(message: e.cause));
    }
  }
}
