import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cleanodoo/features/auth/presentation/providers/auth_provider.dart';


class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool isRegisterMode = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isRegisterMode ? 'Register' : 'Login'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Consumer<AuthProviders>(
          builder: (context, auth, _) {
            return Column(
              children: [
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _passwordController,
                  decoration: const InputDecoration(labelText: 'Password'),
                  obscureText: true,
                ),
                const SizedBox(height: 20),
                if (auth.is_Loading)
                  const CircularProgressIndicator()
                else
                  ElevatedButton(
                    onPressed: () {
                      final email = _emailController.text.trim();
                      final password = _passwordController.text;

                      if (isRegisterMode) {
                        auth.register(email, password);
                      } else {
                        auth.login(email, password);
                      }
                    },
                    child: Text(isRegisterMode ? 'Register' : 'Login'),
                  ),
                TextButton(
                  onPressed: () {
                    setState(() => isRegisterMode = !isRegisterMode);
                  },
                  child: Text(
                    isRegisterMode
                        ? 'Already have account? Login'
                        : 'Need account? Register',
                  ),
                ),
                if (auth.message != null) ...[
                  const SizedBox(height: 16),
                  Text(auth.message!),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}