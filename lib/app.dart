// MaterialApp setup: light/dark themes, saved preferences and root routing.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_strings.dart';
import 'package:food_delivery_app/core/theme/app_theme.dart';
import 'package:food_delivery_app/core/theme/theme_provider.dart';
import 'package:food_delivery_app/features/auth/presentation/auth_gate.dart';
import 'package:food_delivery_app/features/onboarding/presentation/onboarding_page.dart';
import 'package:food_delivery_app/features/onboarding/providers/onboarding_provider.dart';

class FoodDeliveryApp extends StatelessWidget {
  const FoodDeliveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeMode = context.select<ThemeProvider, ThemeMode>(
      (provider) => provider.themeMode,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      home: const AppRoot(),
    );
  }
}

class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    final showIntro = context.select<OnboardingProvider, bool>(
      (provider) => provider.shouldShow,
    );

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      child: showIntro
          ? const OnboardingPage(key: ValueKey<String>('onboarding'))
          : const AuthGate(key: ValueKey<String>('auth')),
    );
  }
}
