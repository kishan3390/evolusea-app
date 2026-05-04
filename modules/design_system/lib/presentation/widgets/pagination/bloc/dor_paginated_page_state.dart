import 'package:core/domain/pagination/model/dor_paginated_list_page.dart';
import 'package:equatable/equatable.dart';

class DorPaginatedPageState<ListItem> extends Equatable {
  final List<DorPaginatedListPage<ListItem>> loadedPages;
  final bool isLoading;

  const DorPaginatedPageState({required this.loadedPages, required this.isLoading});

  DorPaginatedPageState<ListItem> copyWith({List<DorPaginatedListPage<ListItem>>? loadedPages, bool? isLoading}) =>
      DorPaginatedPageState<ListItem>(
        loadedPages: loadedPages ?? this.loadedPages,
        isLoading: isLoading ?? this.isLoading,
      );

  @override
  List<Object?> get props => <Object?>[loadedPages, isLoading];
}
