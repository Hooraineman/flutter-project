import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/common.dart';
import 'receipt_screen.dart';

class NewOrderScreen extends StatefulWidget {
  const NewOrderScreen({super.key, this.customerName = 'Sara Khan'});
  final String customerName;

  @override
  State<NewOrderScreen> createState() => _NewOrderScreenState();
}

class _NewOrderScreenState extends State<NewOrderScreen> {
  static const _garments = ['Shirt', 'Pant', 'Suit', 'Shalwar kameez'];
  String _garment = 'Shalwar kameez';

  void _save() {
    // UI only: the order is not stored yet. Replace so Back returns to Orders.
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const ReceiptScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const BackHeader('New order'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                children: [
                  LabeledField(
                      label: 'Customer', initialValue: widget.customerName),
                  const SizedBox(height: 12),
                  Text('Garment', style: body(12, color: AppColors.muted)),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final g in _garments)
                        FilterChipItem(
                          label: g,
                          selected: g == _garment,
                          onTap: () => setState(() => _garment = g),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Row(
                    children: [
                      Expanded(
                          child: LabeledField(
                              label: 'Fabric', initialValue: 'Cotton')),
                      SizedBox(width: 10),
                      Expanded(
                          child: LabeledField(
                              label: 'Quantity',
                              initialValue: '2',
                              keyboardType: TextInputType.number)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const LabeledField(
                      label: 'Delivery date', initialValue: '30 Nov 2026'),
                  const SizedBox(height: 12),
                  const Row(
                    children: [
                      Expanded(
                          child: LabeledField(
                              label: 'Total (₨)',
                              initialValue: '6,000',
                              keyboardType: TextInputType.number)),
                      SizedBox(width: 10),
                      Expanded(
                          child: LabeledField(
                              label: 'Advance (₨)',
                              initialValue: '2,000',
                              keyboardType: TextInputType.number)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const LabeledField(
                    label: 'Design notes',
                    initialValue: 'Collar with piping',
                    maxLines: 3,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: PrimaryButton(label: 'Save order', onPressed: _save),
            ),
          ],
        ),
      ),
    );
  }
}
