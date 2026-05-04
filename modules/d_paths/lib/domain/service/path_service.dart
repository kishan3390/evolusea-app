import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_paths/domain/models/create_path_request.dart';
import 'package:d_paths/domain/models/path_quota_wrapper.dart';
import 'package:d_paths/domain/models/user_path.dart';

enum PathEvent { refresh }

abstract class PathService {
  Future<Either<HttpError, UserPath>> completePath(String pathId);

  Future<Either<HttpError, UserPath>> restorePath(String pathId);

  Future<Either<HttpError, void>> deletePath(String pathId);

  Future<Either<HttpError, UserPath>> getPath(String pathId);

  Future<Either<HttpError, UserPath>> createPath(CreatePathRequest request);

  Future<Either<HttpError, UserPath>> updatePath(CreatePathRequest request, String pathId);

  Future<Either<HttpError, DorPaginatedList<UserPath>>> getPaths({
    required int page,
    required int perPage,
    DateTime? dateFrom,
    DateTime? dateTo,
    DateTime? createdFrom,
    DateTime? createdTo,
  });

  Future<Either<HttpError, PathQuotaWrapper>> getPathQuota();

  Stream<PathEvent> getRefreshStream();

  void notifyRefreshStream(PathEvent event);
}
