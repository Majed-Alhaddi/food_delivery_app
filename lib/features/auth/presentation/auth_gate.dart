// Decides between the branded loader, auth flow and the main app shell.
import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/widgets/app_shell.dart';
import 'package:food_delivery_app/core/widgets/loading_view.dart';
import 'package:food_delivery_app/features/auth/presentation/auth_flow.dart';
import 'package:food_delivery_app/features/order/providers/orders_provider.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  StreamSubscription<User?>? _authSubscription;

  @override
  void initState() {
    super.initState();
    final orders = context.read<OrdersProvider>();
    _authSubscription = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (user == null) {
        orders.stop();
      } else {
        orders.listen(user.uid);
      }
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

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
