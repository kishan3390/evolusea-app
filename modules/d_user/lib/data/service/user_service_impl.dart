import 'dart:async';
import 'dart:ui';

import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/enums/app_languages.dart';
import 'package:core/domain/enums/compass_personality.dart';
import 'package:core/domain/enums/goal.dart';
import 'package:core/domain/general/service/app_language_service.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_user/data/data_source/user_api_data_source.dart';
import 'package:d_user/data/model/compass_config_dto.dart';
import 'package:d_user/data/model/compass_config_request_dto.dart';
import 'package:d_user/data/model/profile_dto.dart';
import 'package:d_user/domain/model/compass_config.dart';
import 'package:d_user/domain/model/profile_request.dart';
import 'package:d_user/domain/model/profile.dart';
import 'package:d_user/domain/service/user_service.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:core/utils/error_handling/extension/dio_error_extension.dart';
import 'package:fimber/fimber.dart';

@LazySingleton(as: UserService)
class UserServiceImpl implements UserService {
  final UserApiDataSource _userApiDataSource;
  final AppLanguageService _appLanguageService;

  UserServiceImpl(this._userApiDataSource, this._appLanguageService);

  final StreamController<UserEvent> _streamController = StreamController<UserEvent>.broadcast();

  @override
  Stream<UserEvent> get eventStream => _streamController.stream;

  Profile? _profile;

  @override
  void onLoggedOut() {
    _profile = null;
  }

  @override
  void onDeletedAccount() {
    _profile = null;
  }

  @override
  Future<Either<HttpError, Profile>> createProfile(ProfileRequest request) async {
    try {
      final Locale locale = await _appLanguageService.getLanguage() ?? AppLanguage.english.locale;

      final ProfileDto profileDto = await _userApiDataSource.createProfile(request.toDto(locale.languageCode));
      _profile = profileDto.toDomain();
      return Success<HttpError, Profile>(_profile!);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, Profile>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, Profile>> updateProfile(ProfileRequest request) async {
    try {
      final Locale locale = await _appLanguageService.getLanguage() ?? AppLanguage.english.locale;

      final ProfileDto profileDto = await _userApiDataSource.updateProfile(request.toDto(locale.languageCode));
      _profile = profileDto.toDomain();
      _streamController.add(UserEvent.personalDetailsChanged);
      return Success<HttpError, Profile>(_profile!);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, Profile>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, Profile>> getProfile({bool forceRefresh = false}) async {
    try {
      if (_profile != null && !forceRefresh) {
        Fimber.i("Returning cached profile: $_profile");
        return Success<HttpError, Profile>(_profile!);
      }
      final ProfileDto profileDto = await _userApiDataSource.getProfile();
      _profile = profileDto.toDomain();
      return Success<HttpError, Profile>(_profile!);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, Profile>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, CompassConfig>> getCompassConfig() async {
    try {
      final CompassConfigDto compassConfigDto = await _userApiDataSource.getCompassConfig();
      return Success<HttpError, CompassConfig>(compassConfigDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, CompassConfig>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, void>> sendCompassConfig(Goal goal, CompassPersonality compassPersonality) async {
    try {
      await _userApiDataSource.sendCompassConfig(
        CompassConfigRequestDto(
          goal: goal.value,
          personality: compassPersonality.value,
        ),
      );
      return const Success<HttpError, void>(null);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, void>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, void>> updateCompassConfig(Goal goal, CompassPersonality compassPersonality) async {
    try {
      await _userApiDataSource.updateCompassConfig(
        CompassConfigRequestDto(
          goal: goal.value,
          personality: compassPersonality.value,
        ),
      );
      _streamController.add(UserEvent.compassChanged);
      return const Success<HttpError, void>(null);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, void>(e.handleException);
    }
  }

  @override
  @disposeMethod
  void dispose() => _streamController.close();
}
