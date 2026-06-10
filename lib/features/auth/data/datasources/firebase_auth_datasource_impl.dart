import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_auth_datasource.dart';

class FirebaseAuthDataSourceImpl
    implements FirebaseAuthDatasource {

  final FirebaseAuth firebaseAuth;

  FirebaseAuthDataSourceImpl(this.firebaseAuth,);

  @override
  Future<String> registerEmployee({
    required String email,
    required String password,
  }) async {
    final credential =
    await firebaseAuth
        .createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    return credential.user!.uid;
  }


  @override
  Future<String> login({
    required String email,
    required String password,
  }) async {
    final credential =
    await firebaseAuth
        .signInWithEmailAndPassword(
      email: email,
      password: password,
    );
 final credential =
    return credential.user!.uid;
  }

  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }

}