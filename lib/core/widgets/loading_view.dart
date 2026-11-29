// Branded loading state used while Firebase restores the session.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/constants/app_strings.dart';
import 'package:food_delivery_app/core/widgets/wordmark.dart';

class BrandedLoadingView extends StatelessWidget {
  const BrandedLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const AppWordmark(),
            const SizedBox(height: AppSpacing.lg),
            Text(AppStrings.tagline, style: text.bodyMedium),
            const SizedBox(height: AppSpacing.xl),
            SizedBox(
              width: AppSpacing.progressWidth,
              child: LinearProgressIndicator(
                minHeight: 3,
                color: colors.primary,
                backgroundColor: colors.surfaceContainerHighest,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              AppStrings.loading,
              style: text.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
