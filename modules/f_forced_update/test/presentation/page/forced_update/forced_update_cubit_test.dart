import 'dart:async';

import 'package:core/domain/general/service/app_info_service.dart';
import 'package:core/domain/general/service/remote_config_service.dart';
import 'package:core/utils/error_handling/either.dart';
import 'package:core/utils/error_handling/errors/other_errors.dart';
import 'package:d_firebase_analytics/domain/service/analytics_service.dart';
import 'package:f_forced_update/domain/use_case/get_min_app_version_use_case.dart';
import 'package:f_forced_update/presentation/page/forced_update/cubit/forced_update_cubit.dart';
import 'package:f_forced_update/presentation/page/forced_update/cubit/forced_update_state.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:version/version.dart';

import 'forced_update_cubit_test.mocks.dart';

@GenerateMocks(<Type>[AppInfoService, RemoteConfigService, GetMinAppVersionUseCase, AnalyticsService])
void main() {
  late ForcedUpdateCubit cubit;

  late MockAppInfoService mockAppInfoService;
  late MockRemoteConfigService mockRemoteConfigService;
  late MockGetMinAppVersionUseCase mockGetMinAppVersionUseCase;
  late MockAnalyticsService mockAnalyticsService;

  final StreamController<RemoteConfigUpdate> streamController = StreamController<RemoteConfigUpdate>.broadcast();

  setUp(() {
    mockAppInfoService = MockAppInfoService();
    mockRemoteConfigService = MockRemoteConfigService();
    mockGetMinAppVersionUseCase = MockGetMinAppVersionUseCase();
    mockAnalyticsService = MockAnalyticsService();
    cubit = ForcedUpdateCubit(
      mockAppInfoService,
      mockRemoteConfigService,
      mockGetMinAppVersionUseCase,
      mockAnalyticsService,
    );
  });

  tearDownAll(streamController.close);

  group('ForceUpdateCubit', () {
    group('init', () {
      test('should subscribe remote config change stream', () {
        when(
          mockRemoteConfigService.remoteConfigUpdateStream,
        ).thenAnswer((_) => const Stream<RemoteConfigUpdate>.empty());

        cubit.init();

        verify(mockRemoteConfigService.remoteConfigUpdateStream).called(1);
      });
    });

    test('should emit ForceUpdateStateUpdatedVersion when remote config change event comes and app version is greater'
        ' or equal to minAppVersion', () {
      when(mockRemoteConfigService.remoteConfigUpdateStream).thenAnswer((_) => streamController.stream);
      when(mockGetMinAppVersionUseCase()).thenReturn(Success<FirebaseError, Version>(Version.parse('1.0.0')));
      when(mockAppInfoService.appVersion).thenReturn(Version.parse('1.0.0'));

      cubit.init();
      streamController.add(RemoteConfigUpdate(<String>{}));

      expect(cubit.stream, emits(const ForcedUpdateStateUpdatedVersion()));
    });
  });
}
