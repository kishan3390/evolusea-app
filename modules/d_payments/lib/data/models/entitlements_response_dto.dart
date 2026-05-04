import 'package:json_annotation/json_annotation.dart';
import 'package:d_payments/domain/models/entitlements_response.dart';

part 'entitlements_response_dto.g.dart';

@JsonSerializable()
class EntitlementsResponseDto {
  final bool isPremium;
  final String id;

  EntitlementsResponseDto({required this.isPremium, required this.id});

  factory EntitlementsResponseDto.fromJson(Map<String, dynamic> json) => _$EntitlementsResponseDtoFromJson(json);
}

extension EntitlementsResponseDtoMapper on EntitlementsResponseDto {
  EntitlementsResponse toDomain() => EntitlementsResponse(
    isPremium: isPremium,
    id: id,
  );
}