import 'package:core/domain/pagination/model/dor_paginated_list_page.dart';

/// An abstract for a service that loads a paginated list of items.
///
/// You need to implement this interface when you want to use [DorPaginatedPage] in conjunction with [DorPaginatedPageBloc].
abstract interface class DorPaginatedListLoader<ListItem> {
  /// The initial page id.
  String get initialPageId;

  /// Loads the next page of items.
  Future<DorPaginatedListPage<ListItem>> loadNextPage(String pageId);
}
