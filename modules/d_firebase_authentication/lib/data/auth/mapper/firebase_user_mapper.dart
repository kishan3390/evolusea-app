import 'package:d_firebase_authentication/domain/auth/model/logged_user.dart';
import 'package:firebase_auth/firebase_auth.dart';

const String _kEmailProviderId = 'password';
const String _kGoogleProviderId = 'google.com';
const String _kAppleProviderId = 'apple.com';

extension FirebaseUserMapper on User {
  LoggedUser toDomain() => switch (providerData.first.providerId) {
    _kEmailProviderId => EmailLoggedUser(
      id: uid,
      email: email!,
      emailVerified: emailVerified,
      isNewUser: metadata.creationTime == metadata.lastSignInTime,
    ),
    _kGoogleProviderId => GoogleLoggedUser(
      id: uid,
      email: email!,
      emailVerified: emailVerified,
      isNewUser: metadata.creationTime == metadata.lastSignInTime,
    ),
    _kAppleProviderId => AppleLoggedUser(
      id: uid,
      email: email!,
      emailVerified: emailVerified,
      isNewUser: metadata.creationTime == metadata.lastSignInTime,
    ),
    _ => throw UnimplementedError('Provider not implemented: ${providerData.first.providerId}'),
  };
}
