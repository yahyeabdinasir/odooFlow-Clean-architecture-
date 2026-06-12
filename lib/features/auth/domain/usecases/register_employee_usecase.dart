import 'package:cleanodoo/features/auth/domain/entities/employee.dart';
import 'package:cleanodoo/features/auth/domain/repositories/auth_repository.dart';


class RegisterEmployeeUseCase {
  final AuthRepository repesotiry;


  RegisterEmployeeUseCase(this.repesotiry);

  Future<Employee> call({
    required String email,
    required String password
  }) {
    return repesotiry.registerEmployee(email: email, password: password);
  }


}