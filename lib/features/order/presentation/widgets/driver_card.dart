// Driver photo, name, status-aware ETA and contact actions.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_images.dart';
import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/widgets/app_card.dart';
import 'package:food_delivery_app/core/widgets/app_dialog.dart';
import 'package:food_delivery_app/core/widgets/network_image_box.dart';
import 'package:food_delivery_app/features/order/models/order.dart';

class DriverCard extends StatelessWidget {
  const DriverCard({super.key, required this.status});

  final OrderStatus status;

  void _showContactInfo(BuildContext context, String message) {
    showDialog<void>(
      context: context,
      builder: (context) => AppDialog(
        title: 'Contact your driver',
        message: message,
        primaryLabel: 'Got it',
        onPrimary: () => Navigator.of(context).pop(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final eta = switch (status) {
      OrderStatus.preparing => 'Your order is being prepared',
      OrderStatus.onTheWay => 'Arriving in about 15 minutes',
      OrderStatus.delivered => 'Delivered. Enjoy your meal.',
    };

    return AppCard(
      child: Row(
        children: <Widget>[
          SizedBox(
            width: AppSpacing.avatarSize,
            child: NetworkImageBox(
              imageUrl: AppImages.driverAvatar,
              semanticLabel: 'Your delivery driver',
              aspectRatio: 1,
              radius: AppRadius.pill,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('Alex Morgan', style: text.titleMedium),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  eta,
                  style: text.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Message driver',
            onPressed: () => _showContactInfo(
              context,
              'Your driver will message you when they are nearby.',
            ),
            icon: Icon(Icons.message_outlined, color: colors.primary),
          ),
          IconButton(
            tooltip: 'Call driver',
            onPressed: () => _showContactInfo(
              context,
              'Calling is available once the driver is on the way.',
            ),
            icon: Icon(Icons.call_outlined, color: colors.primary),
          ),
        ],
      ),
    );
  }
}
