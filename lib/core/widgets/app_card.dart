// Repeatable card surface used across feature widgets.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/theme/app_colors.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = AppSpacing.lg,
  });

  final Widget child;
  final VoidCallback? onTap;
  final double padding;

  @override
  Widget build(BuildContext context) {
    final card = Card(
      child: Padding(padding: EdgeInsets.all(padding), child: child),
    );

    if (onTap == null) return card;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.large),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(onTap: onTap, child: card),
      ),
    );
  }
}
