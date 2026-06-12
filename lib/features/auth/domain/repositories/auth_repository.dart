import 'package:cleanodoo/features/auth/domain/entities/employee.dart';

abstract class AuthRepository {
  Future<Employee> registerEmployee({
    required String email,
    required String password,
  });

  Future<Employee> login({required String email, required String password});


  Future<void> logout();
}
