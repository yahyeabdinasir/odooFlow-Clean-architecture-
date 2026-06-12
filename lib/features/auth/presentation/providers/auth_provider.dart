import 'package:flutter/foundation.dart';
import 'package:cleanodoo/features/auth/domain/entities/employee.dart';
import 'package:cleanodoo/features/auth/domain/usecases/login_usecase.dart';
import 'package:cleanodoo/features/auth/domain/usecases/register_employee_usecase.dart';

class AuthProviders extends ChangeNotifier {
  final RegisterEmployeeUseCase registerEmployeeUseCase;
  final LoginUseCase loginUseCase;

  AuthProviders({
    required this.registerEmployeeUseCase,
    required this.loginUseCase,
  });

  bool is_Loading = false;

  String? message;

  Employee? CurentUser;

  Future<void> register(String email, String password) async {
    is_Loading = true;
    message = null;
    notifyListeners();

    try {
      CurentUser = await registerEmployeeUseCase(
        email: email,
        password: password,
      );
      message = 'registered successfully: ${CurentUser?.name} ';
    } catch (e) {
      message = e.toString();
    }
    is_Loading = false;
  }

  Future<void> login(String email, String password) async {
    is_Loading = true;
    message = null;
    notifyListeners();

    try {
      CurentUser = await loginUseCase(email: email, password: password);
      message = "loged in ${CurentUser?.email}";
    } catch (e) {
      message = e.toString();
    }

    is_Loading = false;
    notifyListeners();
  }
}
