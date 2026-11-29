// Three-slide first-run intro with local completion state.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_images.dart';
import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/widgets/wordmark.dart';
import 'package:food_delivery_app/core/widgets/network_image_box.dart';
import 'package:food_delivery_app/core/widgets/primary_button.dart';
import 'package:food_delivery_app/features/onboarding/providers/onboarding_provider.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _index = 0;

  static const List<_IntroSlide> _slides = <_IntroSlide>[
    _IntroSlide(
      image: AppImages.onboardingExplore,
      semanticLabel: 'A fresh colorful salad bowl',
      heading: 'Discover good food',
      body: 'Browse a menu built around fresh favorites and daily cravings.',
    ),
    _IntroSlide(
      image: AppImages.onboardingChoose,
      semanticLabel: 'A juicy burger on a plate',
      heading: 'Make it yours',
      body: 'Pick your extras, set your address and check out in a few taps.',
    ),
    _IntroSlide(
      image: AppImages.onboardingEnjoy,
      semanticLabel: 'A rich dessert cake',
      heading: 'Enjoy every bite',
      body: 'Follow your order from the kitchen to your door.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await context.read<OnboardingProvider>().complete();
  }

  void _next() {
    if (_index < _slides.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
      );
      return;
    }
    unawaited(_finish());
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final isLast = _index == _slides.length - 1;

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth > AppSpacing.maxContentWidth
                ? AppSpacing.maxContentWidth
                : constraints.maxWidth;
            return Center(
              child: SizedBox(
                width: width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    const Padding(
                      padding: EdgeInsets.all(AppSpacing.lg),
                      child: AppWordmark(small: true),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => unawaited(_finish()),
                        child: const Text('Skip'),
                      ),
                    ),
                    Expanded(
                      child: PageView(
                        controller: _controller,
                        onPageChanged: (index) {
                          setState(() => _index = index);
                        },
                        children: _slides
                            .map((slide) => _IntroSlideView(slide: slide))
                            .toList(),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List<Widget>.generate(_slides.length, (index) {
                        final active = index == _index;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          width: active ? AppSpacing.lg : AppSpacing.sm,
                          height: AppSpacing.sm,
                          margin: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color: active
                                ? colors.primary
                                : colors.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      child: PrimaryButton(
                        label: isLast ? 'Get started' : 'Next',
                        onPressed: _next,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      'Good food, delivered warm.',
                      style: text.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _IntroSlide {
  const _IntroSlide({
    required this.image,
    required this.semanticLabel,
    required this.heading,
    required this.body,
  });

  final String image;
  final String semanticLabel;
  final String heading;
  final String body;
}

class _IntroSlideView extends StatelessWidget {
  const _IntroSlideView({required this.slide});

  final _IntroSlide slide;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          NetworkImageBox(
            imageUrl: slide.image,
            semanticLabel: slide.semanticLabel,
            aspectRatio: 1.2,
            radius: AppRadius.extraLarge,
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(slide.heading, style: text.displaySmall),
          const SizedBox(height: AppSpacing.md),
          Text(slide.body, style: text.bodyMedium),
        ],
      ),
    );
  }
}
