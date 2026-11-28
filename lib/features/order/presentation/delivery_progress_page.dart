// Order success screen: receipt save state, progress, receipt and driver.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/widgets/primary_button.dart';
import 'package:food_delivery_app/core/widgets/section_title.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';
import 'package:food_delivery_app/features/order/data/firestore_service.dart';
import 'package:food_delivery_app/features/order/presentation/widgets/driver_card.dart';
import 'package:food_delivery_app/features/order/presentation/widgets/progress_steps.dart';
import 'package:food_delivery_app/features/order/presentation/widgets/receipt_card.dart';

enum _SaveStatus { saving, saved, error }

class DeliveryProgressPage extends StatefulWidget {
  const DeliveryProgressPage({super.key});

  @override
  State<DeliveryProgressPage> createState() => _DeliveryProgressState();
}

class _DeliveryProgressState extends State<DeliveryProgressPage> {
  final FirestoreService _firestore = FirestoreService();
  late String _receipt;
  _SaveStatus _status = _SaveStatus.saving;

  @override
  void initState() {
    super.initState();
    _receipt = context.read<CartProvider>().displayCartReceipt();
    _saveReceipt();
  }

  Future<void> _saveReceipt() async {
    setState(() => _status = _SaveStatus.saving);
    try {
      await _firestore.saveOrder(_receipt);
      if (mounted) setState(() => _status = _SaveStatus.saved);
    } catch (_) {
      if (mounted) setState(() => _status = _SaveStatus.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Order confirmed')),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth > AppSpacing.maxContentWidth
                ? AppSpacing.maxContentWidth
                : constraints.maxWidth;
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: SizedBox(
                  width: width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Text('Thank you for your order', style: text.headlineMedium),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'We are getting your food ready. Sit tight.',
                        style: text.bodyMedium,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _SaveStatusBanner(
                        status: _status,
                        onRetry: _saveReceipt,
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      const SectionTitle(title: 'Delivery progress'),
                      const ProgressSteps(),
                      const SizedBox(height: AppSpacing.xl),
                      const SectionTitle(title: 'Your driver'),
                      const DriverCard(),
                      const SizedBox(height: AppSpacing.xl),
                      ReceiptCard(receipt: _receipt),
                      const SizedBox(height: AppSpacing.xl),
                      PrimaryButton(
                        label: 'Back to menu',
                        onPressed: () {
                          Navigator.of(context).popUntil((route) => route.isFirst);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SaveStatusBanner extends StatelessWidget {
  const _SaveStatusBanner({required this.status, required this.onRetry});

  final _SaveStatus status;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    if (status == _SaveStatus.saving) {
      return Row(
        children: <Widget>[
          SizedBox(
            width: AppSpacing.smallLoader,
            height: AppSpacing.smallLoader,
            child: CircularProgressIndicator(strokeWidth: 2, color: colors.primary),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text('Saving your receipt...', style: text.bodyMedium),
        ],
      );
    }

    if (status == _SaveStatus.error) {
      return Row(
        children: <Widget>[
          Expanded(
            child: Text(
              'Receipt could not be saved.',
              style: text.bodyMedium?.copyWith(color: colors.error),
            ),
          ),
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      );
    }

    return Text(
      'Receipt saved to your order history.',
      style: text.bodyMedium?.copyWith(color: colors.primary),
    );
  }
}
