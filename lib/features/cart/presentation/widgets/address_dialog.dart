// Editable delivery address dialog shared by home and settings.
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:food_delivery_app/core/constants/app_spacing.dart';
import 'package:food_delivery_app/core/utils/validators.dart';
import 'package:food_delivery_app/core/widgets/app_text_field.dart';
import 'package:food_delivery_app/features/cart/providers/cart_provider.dart';

Future<void> showAddressDialog(BuildContext context) {
  final controller = TextEditingController(
    text: context.read<CartProvider>().deliveryAddress,
  );
  return showDialog<void>(
    context: context,
    builder: (context) => _AddressDialog(controller: controller),
  );
}

class _AddressDialog extends StatefulWidget {
  const _AddressDialog({required this.controller});

  final TextEditingController controller;

  @override
  State<_AddressDialog> createState() => _AddressDialogState();
}

class _AddressDialogState extends State<_AddressDialog> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    context.read<CartProvider>().updateDeliveryAddress(widget.controller.text);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AlertDialog(
      title: const Text('Delivery address'),
      content: Form(
        key: _formKey,
        child: AppTextField(
          label: 'Street address',
          hint: 'House number and street',
          controller: widget.controller,
          maxLines: 2,
          validator: Validators.requiredText,
          suffix: Icon(Icons.location_on_outlined, color: colors.onSurfaceVariant),
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _save,
          child: const Text('Save'),
        ),
      ],
      actionsPadding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
    );
  }
}
