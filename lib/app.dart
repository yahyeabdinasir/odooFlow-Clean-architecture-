import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cleanodoo/core/services/service_locator.dart';
import 'package:cleanodoo/features/auth/presentation/pages/auth_page.dart';
import 'package:cleanodoo/features/auth/presentation/providers/auth_provider.dart';
class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProviders(
        registerEmployeeUseCase: sl(),
        loginUseCase: sl(),
      ),
      child: const MaterialApp(
        home: AuthPage(),
      ),
    );
  }
}
