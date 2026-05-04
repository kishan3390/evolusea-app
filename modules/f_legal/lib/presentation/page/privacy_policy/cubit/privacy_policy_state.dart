import 'package:equatable/equatable.dart';

class PrivacyPolicyState extends Equatable {
  final String? privacyPolicyUrl;

  const PrivacyPolicyState(
    this.privacyPolicyUrl,
  );

  @override
  List<Object?> get props => <Object?>[privacyPolicyUrl];
}
