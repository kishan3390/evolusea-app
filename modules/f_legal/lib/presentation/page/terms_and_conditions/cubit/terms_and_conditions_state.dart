import 'package:equatable/equatable.dart';

class TermsAndConditionsState extends Equatable {
  final String? termsAndConditionsUrl;

  const TermsAndConditionsState(
    this.termsAndConditionsUrl,
  );

  @override
  List<Object?> get props => <Object?>[termsAndConditionsUrl];
}
