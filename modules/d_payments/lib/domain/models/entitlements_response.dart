import 'package:equatable/equatable.dart';

class EntitlementsResponse extends Equatable {
  final bool isPremium;
  final String id;

  EntitlementsResponse({required this.isPremium, required this.id});

  @override
  List<Object?> get props => <Object?>[isPremium, id];
}
