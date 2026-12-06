import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'auth_repository.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';

// switches screens automatically when the user logs in or out
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    // watch rebuilds this widget whenever the user changes
    final authRepo = context.watch<AuthRepository>();

    if (authRepo.user == null) {
      return const LoginScreen();
    }
    return const HomeScreen();
  }
}