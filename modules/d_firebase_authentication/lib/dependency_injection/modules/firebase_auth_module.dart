import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

@module
abstract class FirebaseAuthModule {
  @singleton
  FirebaseAuth get firebaseAuth => FirebaseAuth.instance;

  // TODO(team): add test firebase auth
}
