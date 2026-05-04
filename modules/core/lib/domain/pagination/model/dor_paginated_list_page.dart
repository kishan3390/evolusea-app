import 'package:equatable/equatable.dart';

class DorPaginatedListPage<T> extends Equatable {
  final String pageId;
  final String? nextPageId;
  final List<T> items;

  const DorPaginatedListPage({
    required this.pageId,
    required this.nextPageId,
    required this.items,
  });

  @override
  List<Object?> get props => <Object?>[
    pageId,
    nextPageId,
    items,
  ];
}
