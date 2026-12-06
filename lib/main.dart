import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'auth_repository.dart';
import 'firebase_options.dart';

void main() async {
  // firebase needs the flutter binding before it starts
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    // global authentication portion, every screen below can reach AuthRepository
    ChangeNotifierProvider(
      create: (context) => AuthRepository(),
      child: const MyApp(),
    ),
  );
}