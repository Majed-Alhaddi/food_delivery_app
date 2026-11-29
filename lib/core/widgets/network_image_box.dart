// One cached image widget for every remote photo, with stable layout.
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';

class NetworkImageBox extends StatelessWidget {
  const NetworkImageBox({
    super.key,
    required this.imageUrl,
    required this.semanticLabel,
    this.aspectRatio = 1,
    this.radius = AppRadius.large,
    this.fit = BoxFit.cover,
  });

  final String imageUrl;
  final String semanticLabel;
  final double aspectRatio;
  final double radius;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Semantics(
      label: semanticLabel,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: AspectRatio(
          aspectRatio: aspectRatio,
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            fit: fit,
            width: double.infinity,
            height: double.infinity,
            placeholder: (context, url) => Container(
              color: colors.surfaceContainerHighest,
            ),
            errorWidget: (context, url, error) => Container(
              color: colors.surfaceContainerHighest,
              padding: const EdgeInsets.all(AppSpacing.md),
              alignment: Alignment.center,
              child: Text(
                semanticLabel,
                style: text.bodySmall,
                textAlign: TextAlign.center,
                maxLines: 2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
