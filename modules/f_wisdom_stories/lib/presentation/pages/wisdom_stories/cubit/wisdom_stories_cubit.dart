import 'package:core/domain/pagination/service/dor_paginated_list_loader.dart';
import 'package:d_wisdom_stories/data/service/pagination/wisdom_stories_pagination_service.dart';
import 'package:d_wisdom_stories/domain/model/wisdom_story.dart';
import 'package:design_system/presentation/widgets/pagination/bloc/dor_paginated_page_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class WisdomStoriesCubit extends DorPaginatedPageBloc<WisdomStory> {
  final WisdomStoriesPaginationService _paginationService;

  WisdomStoriesCubit(
    this._paginationService,
  ) : super();

  @override
  DorPaginatedListLoader<WisdomStory> get listLoader => _paginationService;
}