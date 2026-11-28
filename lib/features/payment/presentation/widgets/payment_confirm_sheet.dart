// Styled bottom sheet shown before a mock payment is accepted.
import 'package:flutter/material.dart';

import 'package:food_delivery_app/core/constants/app_radius.dart';
import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/utils/formatters.dart';
import 'package:food_delivery_app/core/widgets/price_row.dart';
import 'package:food_delivery_app/core/widgets/primary_button.dart';

Future<bool?> showPaymentConfirmSheet(
  BuildContext context, {
  required String cardNumber,
  required String expiryDate,
  required String cardHolder,
  required double total,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    builder: (context) => PaymentConfirmSheet(
      cardNumber: cardNumber,
      expiryDate: expiryDate,
      cardHolder: cardHolder,
      total: total,
    ),
  );
}

class PaymentConfirmSheet extends StatelessWidget {
  const PaymentConfirmSheet({
    super.key,
    required this.cardNumber,
    required this.expiryDate,
    required this.cardHolder,
    required this.total,
  });

  final String cardNumber;
  final String expiryDate;
  final String cardHolder;
  final double total;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Center(
              child: Container(
                width: AppSpacing.dragHandleWidth,
                height: AppSpacing.dragHandleHeight,
                decoration: BoxDecoration(
                  color: colors.outlineVariant,
                  borderRadius: BorderRadius.circular(AppRadius.small),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Confirm payment', style: text.headlineSmall),
            const SizedBox(height: AppSpacing.md),
            PriceRow(label: 'Card', value: Formatters.maskedCardNumber(cardNumber)),
            PriceRow(label: 'Expires', value: expiryDate),
            PriceRow(label: 'Name', value: cardHolder),
            const Divider(),
            PriceRow(
              label: 'Amount',
              value: Formatters.price(total),
              emphasized: true,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'This is a demo payment. No real card is charged.',
              style: text.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              label: 'Pay ${Formatters.price(total)}',
              onPressed: () => Navigator.of(context).pop(true),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Go back'),
            ),
          ],
        ),
      ),
    );
  }
}
