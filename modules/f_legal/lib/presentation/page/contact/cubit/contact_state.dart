import 'package:equatable/equatable.dart';

class ContactState extends Equatable {
  final String? contactUrl;

  const ContactState(
    this.contactUrl,
  );

  @override
  List<Object?> get props => <Object?>[contactUrl];
}
