import 'package:equatable/equatable.dart';
import 'package:version/version.dart';

class AppVersionState extends Equatable {
  final Version version;

  const AppVersionState({
    required this.version,
  });

  @override
  List<Object?> get props => <Object?>[version];
}
