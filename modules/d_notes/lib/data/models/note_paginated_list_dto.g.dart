// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_paginated_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotePaginatedListDto _$NotePaginatedListDtoFromJson(
  Map<String, dynamic> json,
) => NotePaginatedListDto(
  totalPages: (json['totalPages'] as num).toInt(),
  totalItems: (json['totalItems'] as num).toInt(),
  hasMore: json['hasMore'] as bool,
  items: (json['items'] as List<dynamic>)
      .map((e) => NoteDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);
