import 'package:flutter/material.dart';

import '../sample_data.dart';
import '../theme.dart';
import '../widgets/common.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Good morning', style: body(13, color: AppColors.muted)),
                  Text('Ahmed Tailors', style: heading(22)),
                ],
              ),
            ),
            const Avatar('AT', size: 40),
          ],
        ),
        const SizedBox(height: 16),
        const Row(
          children: [
            Expanded(child: _StatCard(Icons.event_outlined, '5', 'Due today')),
            SizedBox(width: 10),
            Expanded(child: _StatCard(Icons.hourglass_empty, '12', 'Pending')),
          ],
        ),
        const SizedBox(height: 10),
        const Row(
          children: [
            Expanded(
                child: _StatCard(Icons.check_circle_outline, '4', 'Ready')),
            SizedBox(width: 10),
            Expanded(
                child: _StatCard(Icons.payments_outlined, '₨ 48,500', 'This month')),
          ],
        ),
        const SizedBox(height: 20),
        Text('Recent orders', style: heading(16)),
        const SizedBox(height: 10),
        for (final o in sampleOrders.take(2)) ...[
          OrderCard(o),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard(this.icon, this.value, this.label);
  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: AppColors.roseLight,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, size: 16, color: AppColors.rose),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(value, style: heading(22)),
          ),
          Text(label, style: body(12, color: AppColors.muted)),
        ],
      ),
    );
  }
}
