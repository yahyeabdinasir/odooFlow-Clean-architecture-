
abstract class FirebaseAuthDatasource {
  Future<String> registerEmployee({
    required String email,
    required String password,
  });

  Future<String> login({required String email, required String password});


  Future<void> logout();
}
