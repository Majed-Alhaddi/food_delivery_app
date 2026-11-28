// A serif display font for headlines and a clean sans for body text.
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTextStyles {
  static TextTheme textTheme(ColorScheme colors) {
    TextStyle display(double size, Color color) => GoogleFonts.fraunces(
          fontSize: size,
          fontWeight: FontWeight.w600,
          color: color,
          height: 1.12,
        );

    TextStyle copy(
      double size,
      FontWeight weight,
      Color color, {
      double height = 1.35,
    }) =>
        GoogleFonts.dmSans(
          fontSize: size,
          fontWeight: weight,
          color: color,
          height: height,
        );

    return TextTheme(
      displayLarge: display(46, colors.onSurface),
      displayMedium: display(38, colors.onSurface),
      displaySmall: display(30, colors.onSurface),
      headlineLarge: display(28, colors.onSurface),
      headlineMedium: display(24, colors.onSurface),
      headlineSmall: display(20, colors.onSurface),
      titleLarge: copy(20, FontWeight.w600, colors.onSurface),
      titleMedium: copy(16, FontWeight.w600, colors.onSurface),
      titleSmall: copy(14, FontWeight.w600, colors.onSurface),
      bodyLarge: copy(16, FontWeight.w400, colors.onSurface),
      bodyMedium: copy(14, FontWeight.w400, colors.onSurface),
      bodySmall: copy(12, FontWeight.w400, colors.onSurfaceVariant),
      labelLarge: copy(15, FontWeight.w700, colors.onSurface),
      labelMedium: copy(13, FontWeight.w600, colors.onSurface),
      labelSmall: copy(11, FontWeight.w600, colors.onSurfaceVariant),
    );
  }
}
