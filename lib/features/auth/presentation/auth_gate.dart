// Decides between the branded loader, auth flow and the main app shell.
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/widgets/app_shell.dart';
import 'package:food_delivery_app/core/widgets/loading_view.dart';
import 'package:food_delivery_app/features/auth/presentation/auth_flow.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const BrandedLoadingView();
        }
        if (snapshot.hasData) return const AppShell();
        return const AuthFlow();
      },
    );
  }
}
