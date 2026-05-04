import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:d_paths/domain/models/user_path.dart';
import 'package:d_paths/domain/service/paths_pagination/paths_pagination_service.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_bloc.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_event.dart';
import 'package:injectable/injectable.dart';

@injectable
class SelectPathsCubit extends DorPaginatedPageBloc<UserPath> {
  final PathsPaginationService _paginationService;

  SelectPathsCubit(this._paginationService) : super();

  @override
  DorPaginatedListLoader<UserPath> get listLoader => _paginationService;

  void refresh() {
    add(DorPaginatedPageRefreshEvent());
  }
}
