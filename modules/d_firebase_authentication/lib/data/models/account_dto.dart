import 'package:d_firebase_authentication/domain/auth/model/account.dart';
import 'package:json_annotation/json_annotation.dart';

part 'account_dto.g.dart';

@JsonSerializable()
class AccountDto {
  final String email;
  final String id;

  const AccountDto({
    required this.email,
    required this.id,
  });

  factory AccountDto.fromJson(Map<String, dynamic> json) => _$AccountDtoFromJson(json);
}

extension AccountDtoMapper on AccountDto {
  Account toDomain() => Account(email: email, id: id);
}
