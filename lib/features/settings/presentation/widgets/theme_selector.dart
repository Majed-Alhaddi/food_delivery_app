// Light / Dark / System theme choice.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/theme/theme_provider.dart';

class ThemeSelector extends StatelessWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final mode = context.select<ThemeProvider, ThemeMode>(
      (provider) => provider.themeMode,
    );
    final text = Theme.of(context).textTheme;

    return SegmentedButton<ThemeMode>(
      segments: const <ButtonSegment<ThemeMode>>[
        ButtonSegment<ThemeMode>(
          value: ThemeMode.light,
          label: Text('Light'),
        ),
        ButtonSegment<ThemeMode>(
          value: ThemeMode.dark,
          label: Text('Dark'),
        ),
        ButtonSegment<ThemeMode>(
          value: ThemeMode.system,
          label: Text('System'),
        ),
      ],
      selected: <ThemeMode>{mode},
      onSelectionChanged: (selection) {
        context.read<ThemeProvider>().setThemeMode(selection.first);
      },
      style: ButtonStyle(
        minimumSize: WidgetStateProperty.all(
          const Size(AppSpacing.minTapTarget, AppSpacing.buttonHeight),
        ),
        textStyle: WidgetStateProperty.all(text.labelMedium),
      ),
    );
  }
}
