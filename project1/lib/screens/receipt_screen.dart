import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/common.dart';

class ReceiptScreen extends StatelessWidget {
  const ReceiptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const BackHeader('Receipt'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: softShadow,
                    ),
                    child: Column(
                      children: [
                        Text('Ahmed Tailors', style: heading(20)),
                        const SizedBox(height: 2),
                        Text('Saddar Road, Peshawar',
                            style: body(12, color: AppColors.muted)),
                        const DashedLine(),
                        const _Line('Receipt', '#1042', muted: true),
                        const _Line('Customer', 'Sara Khan', muted: true),
                        const _Line('Date', '27 Nov 2026', muted: true),
                        const DashedLine(),
                        const _Line('Shalwar kameez × 2', '6,000'),
                        const DashedLine(),
                        const _Line('Subtotal', '6,000', muted: true),
                        const _Line('Advance paid', '− 2,000', muted: true),
                        const _Line('Balance due', '₨ 4,000', total: true),
                        const DashedLine(),
                        Text(
                          'Thank you for your trust',
                          style: heading(16).copyWith(
                              fontWeight: FontWeight.w500,
                              fontStyle: FontStyle.italic),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: PrimaryButton(
                label: 'Share as PDF',
                onPressed: () => showSoon(context, 'PDF sharing'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.left, this.right, {this.muted = false, this.total = false});
  final String left;
  final String right;
  final bool muted;
  final bool total;

  @override
  Widget build(BuildContext context) {
    final style = total
        ? body(14, weight: FontWeight.w700, color: AppColors.rose)
        : body(12, color: muted ? AppColors.muted : AppColors.ink);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(left, style: style), Text(right, style: style)],
      ),
    );
  }
}
