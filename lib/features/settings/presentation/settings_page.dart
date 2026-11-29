// Settings: appearance, delivery address, intro and account.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/widgets/app_card.dart';
import 'package:food_delivery_app/core/widgets/section_title.dart';
import 'package:food_delivery_app/features/auth/data/auth_service.dart';
import 'package:food_delivery_app/features/onboarding/providers/onboarding_provider.dart';
import 'package:food_delivery_app/features/settings/presentation/widgets/account_card.dart';
import 'package:food_delivery_app/features/settings/presentation/widgets/settings_address_card.dart';
import 'package:food_delivery_app/features/settings/presentation/widgets/theme_selector.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final email = AuthService().currentUser()?.email ?? 'Signed-in guest';

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth > AppSpacing.maxContentWidth
                ? AppSpacing.maxContentWidth
                : constraints.maxWidth;
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: SizedBox(
                  width: width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      SectionTitle(title: 'Appearance'),
                      AppCard(child: ThemeSelector()),
                      SizedBox(height: AppSpacing.xl),
                      SectionTitle(title: 'Intro'),
                      AppCard(
                        child: ListTile(
                          title: const Text('Show intro again'),
                          subtitle: const Text(
                            'Replay the three welcome screens.',
                          ),
                          onTap: () => unawaited(
                            context.read<OnboardingProvider>().showAgain(),
                          ),
                        ),
                      ),
                      SizedBox(height: AppSpacing.xl),
                      SectionTitle(title: 'Delivery'),
                      SettingsAddressCard(),
                      SizedBox(height: AppSpacing.xl),
                      SectionTitle(title: 'Account'),
                      AccountCard(email: email),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
