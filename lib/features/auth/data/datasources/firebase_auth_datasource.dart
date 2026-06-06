import 'package:cleanodoo/features/auth/data/models/employee_model.dart';


abstract class OdooAuthDataSource{
  future<EmpoloyeeModel?>  getEmployee(){

  }
}
// EmpoloyeeModel