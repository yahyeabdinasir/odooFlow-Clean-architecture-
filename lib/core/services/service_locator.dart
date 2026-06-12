import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import 'package:cleanodoo/features/auth/data/datasources/firebase_auth_datasource.dart';
import 'package:cleanodoo/features/auth/data/datasources/firebase_auth_datasource_impl.dart';
import 'package:cleanodoo/features/auth/data/datasources/odoo_auth_datasource.dart';
import 'package:cleanodoo/features/auth/data/datasources/odoo_auth_datasource_impl.dart';
import 'package:cleanodoo/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:cleanodoo/features/auth/domain/repositories/auth_repository.dart';
import 'package:cleanodoo/features/auth/domain/usecases/login_usecase.dart';
import 'package:cleanodoo/features/auth/domain/usecases/register_employee_usecase.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  sl.registerLazySingleton<http.Client>(() => http.Client());
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);

  sl.registerLazySingleton<OdooAuthDatasource>(
        () => OdooAuthDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<FirebaseAuthDatasource>(
        () => FirebaseAuthDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<AuthRepository>(
        () => AuthRepositoryImpl(
          odoodatasource: sl(),
          firebaseDataSource: sl(),
    ),
  );

  sl.registerLazySingleton(() => RegisterEmployeeUseCase(sl()));
  sl.registerLazySingleton(() => LoginUseCase(sl()));
}