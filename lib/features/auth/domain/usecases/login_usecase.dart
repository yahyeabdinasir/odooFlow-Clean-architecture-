import 'package:cleanodoo/features/auth/domain/entities/employee.dart';
import 'package:cleanodoo/features/auth/domain/repositories/auth_repository.dart';


class LoginUseCase {

  final AuthRepository repesotiry;


  LoginUseCase(this.repesotiry);

  Future<Employee> call({
    required String email,
    required String password
  }) {


  return repesotiry.login(email : email , password : password);
  }

}