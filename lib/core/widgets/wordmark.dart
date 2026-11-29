// Typographic app mark. No logo asset or fast-food icon needed.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_strings.dart';

class AppWordmark extends StatelessWidget {
  const AppWordmark({super.key, this.small = false});

  final bool small;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final style = small
        ? Theme.of(context).textTheme.titleLarge
        : Theme.of(context).textTheme.headlineMedium;

    return Semantics(
      label: AppStrings.appName,
      child: RichText(
        text: TextSpan(
          children: <TextSpan>[
            TextSpan(
              text: AppStrings.appName,
              style: style?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            TextSpan(
              text: '.',
              style: style?.copyWith(color: colors.secondary),
            ),
          ],
        ),
      ),
    );
  }
}
