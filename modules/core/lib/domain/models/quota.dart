import 'package:equatable/equatable.dart';

abstract class Quota extends Equatable {
  final bool isAllowed;

  const Quota({required this.isAllowed});
}
