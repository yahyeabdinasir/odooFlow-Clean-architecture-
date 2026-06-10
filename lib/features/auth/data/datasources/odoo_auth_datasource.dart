import 'package:cleanodoo/features/auth/data/models/employee_model.dart';

abstract class OdooAuthDatasource {
  Future<EmpoloyeeModel?> getEmployeeByEmail(String email);

  Future<void> saveFirebaseUid({
    required int employeeId,
    required String firebaseUid,
  });
}
