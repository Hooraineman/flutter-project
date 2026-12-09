import 'package:flutter/material.dart';

import '../sample_data.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/status_pill.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  static const _filters = ['All', 'Cutting', 'Stitching', 'Ready'];
  int _selected = 0;

  OrderStatus? get _status => switch (_selected) {
        1 => OrderStatus.cutting,
        2 => OrderStatus.stitching,
        3 => OrderStatus.ready,
        _ => null,
      };

  @override
  Widget build(BuildContext context) {
    final list = sampleOrders
        .where((o) => _status == null || o.status == _status)
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
      children: [
        Text('Orders', style: heading(22)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (var i = 0; i < _filters.length; i++)
              FilterChipItem(
                label: _filters[i],
                selected: i == _selected,
                onTap: () => setState(() => _selected = i),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 24),
            child: Center(
              child: Text('No orders in this status',
                  style: body(13, color: AppColors.muted)),
            ),
          ),
        for (final o in list) ...[
          OrderCard(o),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
