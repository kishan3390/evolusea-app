import 'package:core/dependency_injection/dependency_injection.dart';
import 'package:core/domain/general/service/generic_error_handler.dart';
import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:core/utils/error_handling/extension/dio_error_extension.dart';
import 'package:core/utils/extensions/refresh_stream_mixin.dart';
import 'package:d_vision_boards/data/data_source/vision_boards_api_data_source.dart';
import 'package:d_vision_boards/data/models/create_vision_board_request_dto.dart';
import 'package:d_vision_boards/data/models/vision_board_details_dto.dart';
import 'package:d_vision_boards/data/models/vision_board_quota_wrapper_dto.dart';
import 'package:d_vision_boards/data/models/vision_board_simple_dto.dart';
import 'package:d_vision_boards/data/models/vision_board_simple_paginated_list_dto.dart';
import 'package:d_vision_boards/domain/models/create_vision_board_request.dart';
import 'package:d_vision_boards/domain/models/vision_board_details.dart';
import 'package:d_vision_boards/domain/models/vision_board_quota_wrapper.dart';
import 'package:d_vision_boards/domain/models/vision_board_simple.dart';
import 'package:d_vision_boards/domain/service/vision_boards_service.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: VisionBoardsService)
class VisionBoardsServiceImpl with RefreshStreamMixin<VisionBoardEvent> implements VisionBoardsService {
  final VisionBoardsApiDataSource _visionBoardsApiDataSource;

  VisionBoardsServiceImpl(this._visionBoardsApiDataSource);

  @override
  Future<Either<HttpError, DorPaginatedList<VisionBoardSimple>>> getVisionBoards({
    required int page,
    required int perPage,
  }) async {
    try {
      final VisionBoardSimplePaginatedListDto visionBoardsPaginatedListDto = await _visionBoardsApiDataSource
          .getVisionBoards(page, perPage);
      return Success<HttpError, DorPaginatedList<VisionBoardSimple>>(
        visionBoardsPaginatedListDto.toDomain(),
      );
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, DorPaginatedList<VisionBoardSimple>>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, VisionBoardQuotaWrapper>> getVisionBoardQuota() async {
    try {
      final VisionBoardQuotaWrapperDto visionBoardQuotaWrapperDto = await _visionBoardsApiDataSource
          .getVisionBoardQuota();
      return Success<HttpError, VisionBoardQuotaWrapper>(visionBoardQuotaWrapperDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, VisionBoardQuotaWrapper>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, VisionBoardSimple>> createVisionBoard(CreateVisionBoardRequest request) async {
    try {
      final VisionBoardSimpleDto visionBoardDto = await _visionBoardsApiDataSource.createVisionBoard(request.toDto());
      notifyRefreshStream(VisionBoardEvent.refresh);
      return Success<HttpError, VisionBoardSimple>(visionBoardDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, VisionBoardSimple>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, VisionBoardDetails>> getVisionBoardDetails(String visionBoardId) async {
    try {
      final VisionBoardDetailsDto visionBoardDetailsDto = await _visionBoardsApiDataSource.getVisionBoardDetails(visionBoardId);
      return Success<HttpError, VisionBoardDetails>(visionBoardDetailsDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, VisionBoardDetails>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, VisionBoardSimple>> updateVisionBoard(CreateVisionBoardRequest request, String visionBoardId) async {
    try {
      final VisionBoardSimpleDto visionBoardDto = await _visionBoardsApiDataSource.updateVisionBoard(visionBoardId, request.toDto());
      notifyRefreshStream(VisionBoardEvent.refresh);
      return Success<HttpError, VisionBoardSimple>(visionBoardDto.toDomain());
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, VisionBoardSimple>(e.handleException);
    }
  }

  @override
  Future<Either<HttpError, void>> deleteVisionBoard(String visionBoardId) async {
    try {
      await _visionBoardsApiDataSource.deleteVisionBoard(visionBoardId);
      notifyRefreshStream(VisionBoardEvent.refresh);
      return const Success<HttpError, void>(null);
    } on DioException catch (e, st) {
      getIt<GenericErrorHandler>().silentlyReportError(e, st);
      return Failure<HttpError, void>(e.handleException);
    }
  }
}
