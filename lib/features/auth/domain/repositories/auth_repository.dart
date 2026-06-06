import 'package:cleanodoo/features/auth/domain/entities/employee.dart';

abstract class AuthRepository {
  Future<Empoyee> registerEmployee({
    required String email,
    required String password,
  });

  Future<Empoyee> login({required String email, required String password});


  Future<void> logout();
}
