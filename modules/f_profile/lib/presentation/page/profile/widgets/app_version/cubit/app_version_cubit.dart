import 'package:core/domain/general/service/app_info_service.dart';
import 'package:core/utils/bloc/dor_cubit.dart';
import 'package:f_profile/presentation/page/profile/widgets/app_version/cubit/app_version_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class AppVersionCubit extends DorCubit<AppVersionState> {
  AppVersionCubit(AppInfoService appInfoService) : super(AppVersionState(version: appInfoService.appVersion));
}
