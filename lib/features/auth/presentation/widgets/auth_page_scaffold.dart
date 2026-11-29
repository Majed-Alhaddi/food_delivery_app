// Shared layout for login and register: photo, wordmark and form.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_images.dart';
import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/widgets/network_image_box.dart';
import 'package:food_delivery_app/core/widgets/wordmark.dart';

class AuthPageScaffold extends StatelessWidget {
  const AuthPageScaffold({
    super.key,
    required this.headline,
    required this.subtitle,
    required this.form,
    required this.footer,
  });

  final String headline;
  final String subtitle;
  final Widget form;
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= AppSpacing.maxContentWidth;
            final hero = NetworkImageBox(
              imageUrl: AppImages.authHero,
              semanticLabel: 'A table of freshly prepared food',
              aspectRatio: isWide ? 0.85 : 1.8,
              radius: AppRadius.extraLarge,
            );

            final content = Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (!isWide) hero,
                SizedBox(height: isWide ? 0 : AppSpacing.xl),
                const AppWordmark(),
                const SizedBox(height: AppSpacing.md),
                Text(headline, style: text.headlineMedium),
                const SizedBox(height: AppSpacing.sm),
                Text(subtitle, style: text.bodyMedium),
                const SizedBox(height: AppSpacing.xl),
                form,
                const SizedBox(height: AppSpacing.lg),
                footer,
              ],
            );

            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isWide ? AppSpacing.maxContentWidth * 1.5 : AppSpacing.maxContentWidth,
                ),
                child: isWide
                    ? Padding(
                        padding: const EdgeInsets.all(AppSpacing.xxl),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Expanded(child: hero),
                            const SizedBox(width: AppSpacing.xxl),
                            Expanded(
                              child: SingleChildScrollView(child: content),
                            ),
                          ],
                        ),
                      )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: content,
                      ),
              ),
            );
          },
        ),
      ),
    );
  }
}
