import 'package:flutter/material.dart';

import '../sample_data.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'customer_details_screen.dart';

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final q = _query.toLowerCase();
    final list = sampleCustomers
        .where((c) => c.name.toLowerCase().contains(q) || c.phone.contains(q))
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
      children: [
        Text('Customers', style: heading(22)),
        const SizedBox(height: 12),
        SearchBox(onChanged: (v) => setState(() => _query = v)),
        const SizedBox(height: 12),
        if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 24),
            child: Center(
              child: Text('No customers found',
                  style: body(13, color: AppColors.muted)),
            ),
          ),
        for (final c in list) ...[
          AppCard(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => CustomerDetailsScreen(customer: c),
              ),
            ),
            child: Row(
              children: [
                Avatar(c.initials),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.name, style: body(14, weight: FontWeight.w700)),
                      Text(c.phone, style: body(12, color: AppColors.muted)),
                    ],
                  ),
                ),
                Text('${c.orders} orders',
                    style: body(12, color: AppColors.muted)),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
