// Simple three-step delivery timeline with a subtle animated fill.
import 'dart:async';

import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';

class ProgressSteps extends StatefulWidget {
  const ProgressSteps({super.key});

  static const List<String> steps = <String>[
    'Preparing',
    'On the way',
    'Delivered',
  ];

  @override
  State<ProgressSteps> createState() => _ProgressStepsState();
}

class _ProgressStepsState extends State<ProgressSteps> {
  int _currentStep = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (_currentStep < ProgressSteps.steps.length - 1) {
        setState(() => _currentStep++);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Row(
      children: List<Widget>.generate(ProgressSteps.steps.length, (index) {
        final done = index <= _currentStep;
        final labelStyle = done
            ? text.labelMedium?.copyWith(color: colors.primary)
            : text.labelMedium?.copyWith(color: colors.onSurfaceVariant);

        return Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                height: AppSpacing.dragHandleHeight,
                margin: const EdgeInsets.only(right: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: done ? colors.primary : colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppRadius.small),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                ProgressSteps.steps[index],
                style: labelStyle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      }),
    );
  }
}
