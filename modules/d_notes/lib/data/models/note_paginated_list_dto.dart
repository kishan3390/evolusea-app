import 'package:core/domain/pagination/model/dor_paginated_list.dart';
import 'package:d_notes/data/models/note_dto.dart';
import 'package:d_notes/domain/models/note.dart';
import 'package:json_annotation/json_annotation.dart';

part 'note_paginated_list_dto.g.dart';

@JsonSerializable(createToJson: false)
class NotePaginatedListDto {
  final int totalPages;
  final int totalItems;
  final bool hasMore;
  final List<NoteDto> items;
  const NotePaginatedListDto({
    required this.totalPages,
    required this.totalItems,
    required this.hasMore,
    required this.items,
  });

  factory NotePaginatedListDto.fromJson(Map<String, dynamic> json) => _$NotePaginatedListDtoFromJson(json);
}

extension NotePaginatedListDtoMapper on NotePaginatedListDto {
  DorPaginatedList<Note> toDomain() => DorPaginatedList<Note>(
    totalPages: totalPages,
    totalItems: totalItems,
    hasMore: hasMore,
    items: items.map((NoteDto noteDto) => noteDto.toDomain()).toList(),
  );
}
