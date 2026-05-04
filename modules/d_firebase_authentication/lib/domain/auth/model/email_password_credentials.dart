import 'package:dor_gen/annotations.dart';
import 'package:equatable/equatable.dart';

@Dto()
class EmailPasswordCredentials extends Equatable {
  final String email;
  final String password;

  const EmailPasswordCredentials({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => <Object?>[email, password];
}
