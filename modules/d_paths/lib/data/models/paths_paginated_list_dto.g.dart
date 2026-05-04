// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paths_paginated_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PathsPaginatedListDto _$PathsPaginatedListDtoFromJson(
  Map<String, dynamic> json,
) => PathsPaginatedListDto(
  totalPages: (json['totalPages'] as num).toInt(),
  totalItems: (json['totalItems'] as num).toInt(),
  hasMore: json['hasMore'] as bool,
  items: (json['items'] as List<dynamic>)
      .map((e) => UserPathDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);
