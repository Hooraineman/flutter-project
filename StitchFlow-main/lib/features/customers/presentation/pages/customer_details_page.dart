import 'package:flutter/material.dart';
import 'package:stitchflow/core/router/routes.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/utils/format.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';
import 'package:stitchflow/features/customers/domain/entities/customer.dart';
import 'package:stitchflow/injection.dart';

class CustomerDetailsPage extends StatelessWidget {
  const CustomerDetailsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final c = ModalRoute.of(context)!.settings.arguments as Customer;
    final history = DI.orders.forCustomer(c.name);
    return Pg(title: 'Customer', children: [
      Box(Row(children: [
        Avatar(initials(c.name), size: 48),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(c.name, style: serif(16)),
          Text(c.phone, style: sans(12, c: C.mt)),
          Text(c.address, style: sans(12, c: C.mt)),
        ]),
        const Spacer(),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('${c.orderCount}', style: serif(18, c: C.sd)),
          Text('orders', style: sans(11, c: C.mt)),
        ]),
      ])),
      gap(18),
      Text('Measurements (in)', style: serif(16)),
      gap(10),
      GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 1.7,
        children: [
          for (final m in c.measurements.entries)
            Container(
              decoration: BoxDecoration(
                  color: C.sl, borderRadius: BorderRadius.circular(12)),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(m.key, style: sans(11, c: C.sd)),
                    Text('${m.value}', style: sans(15, w: FontWeight.w700)),
                  ]),
            ),
        ],
      ),
      gap(18),
      Text('Order history', style: serif(16)),
      gap(10),
      if (history.isEmpty) Text('No orders yet', style: sans(12, c: C.mt)),
      for (final o in history)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Box(Row(children: [
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text('${o.id} · ${o.garment}',
                      style: sans(13, w: FontWeight.w700)),
                  Text(
                    '${o.fabric.isEmpty ? 'Fabric not specified' : o.fabric} · due ${fmtDateY(o.due)}',
                    style: sans(12, c: C.mt),
                  ),
                  if (o.notes.isNotEmpty)
                    Text(o.notes,
                        style: sans(11, c: C.mt),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                ])),
            Pill(o.status.label),
          ])),
        ),
      gap(10),
      Btn('New order', () => Navigator.pushNamed(context, Routes.newOrder)),
    ]);
  }
}
