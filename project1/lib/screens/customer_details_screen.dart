import 'package:flutter/material.dart';

import '../sample_data.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/status_pill.dart';
import 'new_order_screen.dart';

class CustomerDetailsScreen extends StatelessWidget {
  const CustomerDetailsScreen({super.key, required this.customer});
  final Customer customer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const BackHeader('Customer'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                children: [
                  AppCard(
                    child: Row(
                      children: [
                        Avatar(customer.initials, size: 52),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(customer.name, style: heading(18)),
                              Text(customer.phone,
                                  style: body(12, color: AppColors.muted)),
                              Text(customer.address,
                                  style: body(12, color: AppColors.muted)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Measurements (in)', style: heading(16)),
                  const SizedBox(height: 10),
                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 1.7,
                    children: [
                      for (final e in sampleMeasurements.entries)
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.roseLight,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(e.key,
                                  style: body(11, color: AppColors.rose)),
                              Text(e.value,
                                  style: body(15, weight: FontWeight.w700)),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text('Order history', style: heading(16)),
                  const SizedBox(height: 10),
                  const _HistoryRow('#1042 · Shalwar kameez', '27 Nov 2026',
                      OrderStatus.stitching),
                  const SizedBox(height: 10),
                  const _HistoryRow(
                      '#1020 · Kurta', '3 Oct 2026', OrderStatus.delivered),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: PrimaryButton(
                label: 'New order',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        NewOrderScreen(customerName: customer.name),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow(this.title, this.date, this.status);
  final String title;
  final String date;
  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: body(14, weight: FontWeight.w700)),
                Text(date, style: body(12, color: AppColors.muted)),
              ],
            ),
          ),
          StatusPill(status),
        ],
      ),
    );
  }
}
