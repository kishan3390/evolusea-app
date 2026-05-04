import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/extension/dio_error_extension.dart';
import 'package:core/utils/extensions/refresh_stream_mixin.dart';
import 'package:d_paths/data/data_source/paths_api_data_source.dart';
import 'package:d_paths/data/models/create_path_request_dto.dart';
import 'package:d_paths/data/models/path_quota_wrapper_dto.dart';
import 'package:d_paths/data/models/paths_paginated_list_dto.dart';
import 'package:d_paths/data/models/user_path_dto.dart';
import 'package:d_paths/domain/models/create_path_request.dart';
import 'package:d_paths/domain/models/path_quota_wrapper.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_paths/domain/service/path_service.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: PathService)
class PathServiceImpl with RefreshStreamMixin<PathEvent> implements PathService {
  final PathsApiDataSource _pathsApiDataSource;
  PathServiceImpl(this._pathsApiDataSource);

  @override
  Future<Either<HttpError, UserPath>> createPath(CreatePathRequest request) async {
    try {
      final UserPathDto userPathDto = await _pathsApiDataSource.createPath(request.toDto());
      notifyRefreshStream(PathEvent.refresh);
      return Success<HttpError, UserPath>(userPathDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, UserPath>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, UserPath>> updatePath(CreatePathRequest request, String pathId) async {
    try {
      final UserPathDto userPathDto = await _pathsApiDataSource.updatePath(request.toDto(), pathId);
      notifyRefreshStream(PathEvent.refresh);
      return Success<HttpError, UserPath>(userPathDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, UserPath>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, UserPath>> getPath(String pathId) async {
    try {
      final UserPathDto userPathDto = await _pathsApiDataSource.getPath(pathId);
      return Success<HttpError, UserPath>(userPathDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, UserPath>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, void>> deletePath(String pathId) async {
    try {
      await _pathsApiDataSource.deletePath(pathId);
      notifyRefreshStream(PathEvent.refresh);
      return const Success<HttpError, void>(null);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, void>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, DorPaginatedList<UserPath>>> getPaths({
    required int page,
    required int perPage,
    DateTime? dateFrom,
    DateTime? dateTo,
    DateTime? createdFrom,
    DateTime? createdTo,
  }) async {
    try {
      final PathsPaginatedListDto pathsPaginatedListDto = await _pathsApiDataSource.getPaths(
        page,
        perPage,
        dateFrom,
        dateTo,
        createdFrom,
        createdTo,
      );
      return Success<HttpError, DorPaginatedList<UserPath>>(pathsPaginatedListDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, DorPaginatedList<UserPath>>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, UserPath>> completePath(String pathId) async {
    try {
      final UserPathDto userPathDto = await _pathsApiDataSource.completePath(pathId);
      notifyRefreshStream(PathEvent.refresh);
      return Success<HttpError, UserPath>(userPathDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, UserPath>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, UserPath>> restorePath(String pathId) async {
    try {
      final UserPathDto userPathDto = await _pathsApiDataSource.restorePath(pathId);
      notifyRefreshStream(PathEvent.refresh);
      return Success<HttpError, UserPath>(userPathDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, UserPath>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, PathQuotaWrapper>> getPathQuota() async {
    try {
      final PathQuotaWrapperDto pathQuotaWrapperDto = await _pathsApiDataSource.getPathQuota();
      return Success<HttpError, PathQuotaWrapper>(pathQuotaWrapperDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, PathQuotaWrapper>(e.handleException);
    }
  }
}
