import 'package:cleanodoo/features/auth/data/datasources/firebase_auth_datasource.dart';
import 'package:cleanodoo/features/auth/data/datasources/odoo_auth_datasource.dart';
import 'package:cleanodoo/features/auth/domain/entities/employee.dart';
import 'package:cleanodoo/features/auth/domain/repositories/auth_repository.dart';

// register employee




class AuthRepositoryImpl implements AuthRepository {
final OdooAuthDatasource  odoodatasource ;
final FirebaseAuthDatasource  firebaseDataSource;


AuthRepositoryImpl({required this.odoodatasource, required this.firebaseDataSource});


@override
Future<Employee> registerEmployee({required String email, required String password}) async{

  final employee = await odoodatasource.getEmployeeByEmail(email);

  if (employee == null) {
    throw Exception('This email is not registered as an employee in Odoo');
  }
  final  firebaseUid = await firebaseDataSource.registerEmployee(email : email , password : password );

  return Employee (
    id: employee.id ,
    name: employee.name,
    email: employee.email,
    firebaseUid: firebaseUid,

  );



}

@override
Future<Employee> login({
  required String email,
  required String password,
}) async {
  final firebaseUid = await firebaseDataSource.login(
    email: email,
    password: password,
  );
  return Employee(
    id: 0,
    name: 'User',
    email: email,
    firebaseUid: firebaseUid,
  );
}


@override
Future<void> logout() async {
  await firebaseDataSource.logout();
}




}


// final Employee = await odooDataSource.getEmployeeByEmail(email);
// if (Employee == null) throw Exception("Employee not founf")

// final firebaseUild = await firebaseAuthDataSource.RegisterEmployee(
//     email: email;
//     password:password
// );

// await odooDataSource.saveFirebaseUid(
//     employeeId:Employee.id
//     firebaseUid : firebaseUid
// )

// return Employee;


// final login = await firebaseAuthDataSource.login(
//     email:email
//     password:password
// )

// return(... , firebaseUid : login.uid)