import 'package:core/domain/enums/compass_personality.dart';
import 'package:core/domain/enums/goal.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/http_errors.dart';
import 'package:d_user/domain/model/compass_config.dart';
import 'package:d_user/domain/model/profile_request.dart';
import 'package:d_user/domain/model/profile.dart';
import 'package:flutter/foundation.dart';

abstract class UserService {
  Stream<UserEvent> get eventStream;

  Future<Either<HttpError, Profile>> createProfile(ProfileRequest request);

  Future<Either<HttpError, Profile>> updateProfile(ProfileRequest request);

  Future<Either<HttpError, Profile>> getProfile({bool forceRefresh = false});

  Future<Either<HttpError, CompassConfig>> getCompassConfig();

  Future<Either<HttpError, void>> sendCompassConfig(Goal goal, CompassPersonality compassPersonality);

  Future<Either<HttpError, void>> updateCompassConfig(Goal goal, CompassPersonality compassPersonality);

  void onLoggedOut();

  void onDeletedAccount();

  @protected
  void dispose();
}

enum UserEvent { personalDetailsChanged, compassChanged }
