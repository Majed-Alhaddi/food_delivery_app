// Theme-aware input decoration for the card form fields.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_radius.dart';

InputDecoration cardInputDecoration(
  BuildContext context, {
  required String label,
  required String hint,
}) {
  final colors = Theme.of(context).colorScheme;
  final text = Theme.of(context).textTheme;
  final borderRadius = BorderRadius.circular(AppRadius.medium);

  return InputDecoration(
    labelText: label,
    hintText: hint,
    filled: true,
    fillColor: colors.surfaceContainerLow,
    labelStyle: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
    hintStyle: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
    border: OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(color: colors.outlineVariant),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(color: colors.outlineVariant),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: borderRadius,
      borderSide: BorderSide(color: colors.primary, width: 1.5),
    ),
  );
}
