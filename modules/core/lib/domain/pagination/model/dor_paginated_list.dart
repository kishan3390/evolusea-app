import 'package:equatable/equatable.dart';

class DorPaginatedList<T> extends Equatable {
  final int totalPages;
  final int totalItems;
  final bool hasMore;
  final List<T> items;

  const DorPaginatedList({
    required this.totalPages,
    required this.totalItems,
    required this.hasMore,
    required this.items,
  });

  @override
  List<Object?> get props => <Object?>[
    totalPages,
    totalItems,
    hasMore,
    items,
  ];
}
