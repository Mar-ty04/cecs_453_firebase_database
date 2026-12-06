import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../auth_repository.dart';

// shows the global login, this screen gets the user from Provider, not a constructor
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthRepository>().user;

    // signed in with google or with email and password
    String method = 'Email and password';
    if (user != null) {
      for (final info in user.providerData) {
        if (info.providerId == 'google.com') {
          method = 'Google account';
        }
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text('My Account')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.email),
            title: const Text('Email'),
            subtitle: Text(user?.email ?? ''),
          ),
          ListTile(
            leading: const Icon(Icons.badge),
            title: const Text('Name'),
            subtitle: Text(user?.displayName ?? 'Not set'),
          ),
          ListTile(
            leading: const Icon(Icons.login),
            title: const Text('Signed in with'),
            subtitle: Text(method),
          ),
          ListTile(
            leading: const Icon(Icons.key),
            title: const Text('User ID'),
            subtitle: Text(user?.uid ?? ''),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            icon: const Icon(Icons.logout),
            label: const Text('Sign Out'),
            onPressed: () {
              final navigator = Navigator.of(context);
              context.read<AuthRepository>().signOut();
              navigator.pop(); // back to the auth gate, which shows login
            },
          ),
        ],
      ),
    );
  }
}