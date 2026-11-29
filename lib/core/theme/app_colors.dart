// Warm food palette. ThemeData reads these values; widgets never hardcode colors.
import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color paprika = Color(0xFFD9502B);
  static const Color paprikaLight = Color(0xFFF0724D);
  static const Color paprikaDark = Color(0xFF7A2A12);
  static const Color saffron = Color(0xFFF2A93B);
  static const Color saffronDark = Color(0xFF5B3A08);

  static const Color cream = Color(0xFFFBF6EF);
  static const Color creamDeep = Color(0xFFEFE5D8);
  static const Color creamSoft = Color(0xFFF5EDE3);
  static const Color ink = Color(0xFF1F1A17);
  static const Color inkSoft = Color(0xFF6E625A);
  static const Color line = Color(0xFFC9BBAE);
  static const Color lineSoft = Color(0xFFE4D9CD);

  static const Color night = Color(0xFF141110);
  static const Color nightSurface = Color(0xFF201B18);
  static const Color nightElevated = Color(0xFF2A2420);
  static const Color nightLine = Color(0xFF5C4F46);
  static const Color nightText = Color(0xFFF5ECE3);
  static const Color nightTextSoft = Color(0xFFBCAFA5);

  static const Color paper = Colors.white;
  static const Color transparent = Colors.transparent;
  static const Color error = Color(0xFFB3261E);
}
