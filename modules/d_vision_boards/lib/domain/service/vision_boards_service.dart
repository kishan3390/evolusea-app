import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_vision_boards/domain/models/create_vision_board_request.dart';
import 'package:d_vision_boards/domain/models/vision_board_details.dart';
import 'package:d_vision_boards/domain/models/vision_board_quota_wrapper.dart';
import 'package:d_vision_boards/domain/models/vision_board_simple.dart';

enum VisionBoardEvent { refresh }

abstract class VisionBoardsService {
  Future<Either<HttpError, DorPaginatedList<VisionBoardSimple>>> getVisionBoards({
    required int page,
    required int perPage,
  });

  Future<Either<HttpError, VisionBoardQuotaWrapper>> getVisionBoardQuota();

  Future<Either<HttpError, VisionBoardSimple>> createVisionBoard(CreateVisionBoardRequest request);

  Future<Either<HttpError, VisionBoardDetails>> getVisionBoardDetails(String visionBoardId);

  Future<Either<HttpError, VisionBoardSimple>> updateVisionBoard(CreateVisionBoardRequest request, String visionBoardId);

  Future<Either<HttpError, void>> deleteVisionBoard(String visionBoardId);

  Stream<VisionBoardEvent> getRefreshStream();

  void notifyRefreshStream(VisionBoardEvent event);
}
