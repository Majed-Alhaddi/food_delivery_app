// Signed-in email and a confirmed sign-out action.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/widgets/app_card.dart';
import 'package:food_delivery_app/core/widgets/app_dialog.dart';
import 'package:food_delivery_app/features/auth/data/auth_service.dart';

class AccountCard extends StatelessWidget {
  const AccountCard({super.key, required this.email});

  final String email;

  Future<void> _logout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AppDialog(
        title: 'Sign out?',
        message: 'You will need to sign in again to place another order.',
        primaryLabel: 'Sign out',
        secondaryLabel: 'Cancel',
        onPrimary: () => Navigator.of(context).pop(true),
      ),
    );
    if (confirmed == true && context.mounted) {
      await AuthService().signOut();
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('Signed in as', style: text.bodySmall),
          const SizedBox(height: 4),
          Text(email, style: text.titleMedium),
          const Divider(),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => _logout(context),
              icon: Icon(Icons.logout_outlined, color: colors.error),
              label: Text(
                'Sign out',
                style: text.labelLarge?.copyWith(color: colors.error),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
