// Switches between login and register with a gentle cross-fade.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/features/auth/presentation/login_page.dart';
import 'package:food_delivery_app/features/auth/presentation/register_page.dart';

class AuthFlow extends StatefulWidget {
  const AuthFlow({super.key});

  @override
  State<AuthFlow> createState() => _AuthFlowState();
}

class _AuthFlowState extends State<AuthFlow> {
  bool _showLogin = true;

  void _toggle() => setState(() => _showLogin = !_showLogin);

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      child: _showLogin
          ? LoginPage(key: const ValueKey<String>('login'), onTap: _toggle)
          : RegisterPage(key: const ValueKey<String>('register'), onTap: _toggle),
    );
  }
}
