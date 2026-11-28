// Card preview, card form and mock payment confirmation.
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/constants/app_strings.dart';
import 'package:food_delivery_app/core/utils/formatters.dart';
import 'package:food_delivery_app/core/widgets/app_card.dart';
import 'package:food_delivery_app/core/widgets/primary_button.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';
import 'package:food_delivery_app/features/order/presentation/delivery_progress_page.dart';
import 'package:food_delivery_app/features/payment/presentation/widgets/card_input_decoration.dart';
import 'package:food_delivery_app/features/payment/presentation/widgets/payment_confirm_sheet.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String _cardNumber = '';
  String _expiryDate = '';
  String _cardHolderName = '';
  String _cvvCode = '';
  bool _isCvvFocused = false;

  void _pay() {
    if (!_formKey.currentState!.validate()) return;

    showPaymentConfirmSheet(
      context,
      cardNumber: _cardNumber,
      expiryDate: _expiryDate,
      cardHolder: _cardHolderName,
      total: context.read<CartProvider>().cartTotal,
    ).then((confirmed) {
      if (confirmed == true && mounted) {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => const DeliveryProgressPage(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final total = context.watch<CartProvider>().cartTotal;

    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth > 560 ? 560.0 : constraints.maxWidth;
            return Center(
              child: SizedBox(
                width: width,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      CreditCardWidget(
                        cardNumber: _cardNumber,
                        expiryDate: _expiryDate,
                        cardHolderName: _cardHolderName,
                        cvvCode: _cvvCode,
                        showBackView: _isCvvFocused,
                        onCreditCardWidgetChange: (_) {},
                        bankName: AppStrings.appName,
                        cardBgColor: colors.primary,
                        height: AppSpacing.cardPreviewHeight,
                        isSwipeGestureEnabled: false,
                        isHolderNameVisible: true,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      AppCard(
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                '${AppStrings.total} today',
                                style: text.titleMedium,
                              ),
                            ),
                            Text(
                              Formatters.price(total),
                              style: text.headlineSmall?.copyWith(
                                color: colors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Text('Card details', style: text.titleLarge),
                      const SizedBox(height: AppSpacing.md),
                      CreditCardForm(
                        formKey: _formKey,
                        cardNumber: _cardNumber,
                        expiryDate: _expiryDate,
                        cardHolderName: _cardHolderName,
                        cvvCode: _cvvCode,
                        onCreditCardModelChange: (data) {
                          setState(() {
                            _cardNumber = data.cardNumber;
                            _expiryDate = data.expiryDate;
                            _cardHolderName = data.cardHolderName;
                            _cvvCode = data.cvvCode;
                            _isCvvFocused = data.isCvvFocused;
                          });
                        },
                        obscureCvv: true,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        inputConfiguration: InputConfiguration(
                          cardNumberDecoration: cardInputDecoration(
                            context,
                            label: 'Card number',
                            hint: '1234 5678 9012 3456',
                          ),
                          expiryDateDecoration: cardInputDecoration(
                            context,
                            label: 'Expiry date',
                            hint: 'MM/YY',
                          ),
                          cvvCodeDecoration: cardInputDecoration(
                            context,
                            label: 'CVV',
                            hint: '123',
                          ),
                          cardHolderDecoration: cardInputDecoration(
                            context,
                            label: 'Name on card',
                            hint: 'Full name',
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      PrimaryButton(
                        label: 'Pay ${Formatters.price(total)}',
                        onPressed: _pay,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'Demo checkout. No real payment will be processed.',
                        style: text.bodySmall,
                        textAlign: TextAlign.center,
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
