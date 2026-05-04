// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND
//
//**************************************************************************
//*                                                                        *
//*      ⚡ This code was generated using DroidsOnRoids generator ⚡      *
//*                                                                        *
//**************************************************************************

// **************************************************************************
// DtoGenerator
// **************************************************************************

// ignore_for_file: unused_import

// DTO for EmailPasswordCredentials;
import 'package:json_annotation/json_annotation.dart';
import 'email_password_credentials.dart';
part 'email_password_credentials.dto.g.g.dart';

@JsonSerializable(
  anyMap: null,
  checked: null,
  constructor: null,
  createFieldMap: null,
  disallowUnrecognizedKeys: null,
  explicitToJson: null,
  ignoreUnannotated: null,
  includeIfNull: null,
  genericArgumentFactories: null,
  createPerFieldToJson: null,
  createToJson: true,
  createFactory: true,
)
class EmailPasswordCredentialsDto {
  final String email;
  final String password;

  const EmailPasswordCredentialsDto({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() => _$EmailPasswordCredentialsDtoToJson(this);

  factory EmailPasswordCredentialsDto.fromJson(Map<String, dynamic> json) =>
      _$EmailPasswordCredentialsDtoFromJson(json);
}

extension EmailPasswordCredentialsDtoToEmailPasswordCredentials
    on EmailPasswordCredentialsDto {
  EmailPasswordCredentials toDomain() =>
      EmailPasswordCredentials(email: email, password: password);
}

extension EmailPasswordCredentialsToEmailPasswordCredentialsDto
    on EmailPasswordCredentials {
  EmailPasswordCredentialsDto toDto() =>
      EmailPasswordCredentialsDto(email: email, password: password);
}
