import 'package:equatable/equatable.dart';

class Account extends Equatable {
  final String email;
  final String id;

  const Account({
    required this.email,
    required this.id,
  });

  @override
  List<Object?> get props => <Object?>[email, id];
}
