// Light and dark Material 3 themes built from the warm palette tokens.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/theme/app_colors.dart';
import 'package:food_delivery_app/core/theme/app_text_styles.dart';

abstract final class AppTheme {
  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final ColorScheme colors = ColorScheme.fromSeed(
      seedColor: AppColors.paprika,
      brightness: brightness,
    ).copyWith(
      primary: isDark ? AppColors.paprikaLight : AppColors.paprika,
      onPrimary: isDark ? AppColors.ink : AppColors.paper,
      primaryContainer: isDark ? AppColors.paprikaDark : const Color(0xFFFBE4DA),
      onPrimaryContainer:
          isDark ? const Color(0xFFFFD9C9) : AppColors.paprikaDark,
      secondary: isDark ? const Color(0xFFF7BE61) : AppColors.saffron,
      onSecondary: isDark ? AppColors.ink : AppColors.saffronDark,
      secondaryContainer:
          isDark ? AppColors.saffronDark : const Color(0xFFFDEBCC),
      onSecondaryContainer:
          isDark ? const Color(0xFFFFE2B0) : AppColors.saffronDark,
      tertiary: isDark ? const Color(0xFFE7B79A) : const Color(0xFF8A5A3B),
      onTertiary: isDark ? AppColors.ink : AppColors.paper,
      tertiaryContainer: isDark ? AppColors.nightElevated : AppColors.creamDeep,
      onTertiaryContainer: isDark ? AppColors.nightText : AppColors.ink,
      surface: isDark ? AppColors.night : AppColors.cream,
      onSurface: isDark ? AppColors.nightText : AppColors.ink,
      surfaceContainerLow: isDark ? AppColors.nightSurface : AppColors.paper,
      surfaceContainer: isDark ? AppColors.nightSurface : AppColors.creamSoft,
      surfaceContainerHigh: isDark ? AppColors.nightElevated : AppColors.creamDeep,
      surfaceContainerHighest:
          isDark ? const Color(0xFF332B25) : AppColors.creamDeep,
      onSurfaceVariant:
          isDark ? AppColors.nightTextSoft : AppColors.inkSoft,
      outline: isDark ? AppColors.nightLine : AppColors.line,
      outlineVariant: isDark ? const Color(0xFF3A312B) : AppColors.lineSoft,
      error: AppColors.error,
      onError: AppColors.paper,
      errorContainer: isDark ? const Color(0xFF5C1D17) : const Color(0xFFFFDAD6),
      onErrorContainer: isDark ? const Color(0xFFFFDAD6) : const Color(0xFF410E0B),
      inverseSurface: isDark ? AppColors.nightText : AppColors.nightElevated,
      onInverseSurface: isDark ? AppColors.night : AppColors.nightText,
      inversePrimary: isDark ? AppColors.paprika : const Color(0xFFC85530),
    );

    final TextTheme text = AppTextStyles.textTheme(colors);
    final BorderSide inputBorder = BorderSide(color: colors.outlineVariant);
    final BorderRadius fieldRadius = BorderRadius.circular(AppRadius.medium);
    final RoundedRectangleBorder fieldShape = RoundedRectangleBorder(
      borderRadius: fieldRadius,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colors,
      textTheme: text,
      scaffoldBackgroundColor: colors.surface,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      pageTransitionsTheme: PageTransitionsTheme(
        builders: <TargetPlatform, PageTransitionsBuilder>{
          for (final platform in TargetPlatform.values)
            platform: const FadeForwardsPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: AppSpacing.lg,
        titleTextStyle: text.titleLarge,
        iconTheme: IconThemeData(color: colors.onSurface, size: 24),
      ),
      cardTheme: CardThemeData(
        color: colors.surfaceContainerLow,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.large),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          disabledBackgroundColor: colors.surfaceContainerHighest,
          disabledForegroundColor: colors.onSurfaceVariant,
          minimumSize: const Size(double.infinity, AppSpacing.buttonHeight),
          shape: fieldShape,
          textStyle: text.labelLarge,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          elevation: 0,
          minimumSize: const Size(double.infinity, AppSpacing.buttonHeight),
          shape: fieldShape,
          textStyle: text.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          minimumSize: const Size(AppSpacing.minTapTarget, AppSpacing.minTapTarget),
          textStyle: text.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surfaceContainerLow,
        labelStyle: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        hintStyle: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: inputBorder,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: inputBorder,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: colors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: fieldRadius,
          borderSide: BorderSide(color: colors.error, width: 1.5),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colors.surfaceContainerLow,
        selectedColor: colors.primaryContainer,
        disabledColor: colors.surfaceContainerHighest,
        labelStyle: text.labelMedium?.copyWith(color: colors.onSurface),
        secondaryLabelStyle: text.labelMedium?.copyWith(color: colors.onPrimaryContainer),
        side: BorderSide(color: colors.outlineVariant),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: AppColors.transparent,
        indicatorColor: colors.primaryContainer,
        labelTextStyle: WidgetStateProperty.all(text.labelSmall),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? colors.primary : colors.onSurfaceVariant,
            size: 24,
          );
        }),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.extraLarge),
        ),
        titleTextStyle: text.headlineSmall,
        contentTextStyle: text.bodyMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surface,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.extraLarge),
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.outlineVariant,
        space: AppSpacing.lg,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.inverseSurface,
        contentTextStyle:
            text.bodyMedium?.copyWith(color: colors.onInverseSurface),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
        ),
      ),
    );
  }
}
