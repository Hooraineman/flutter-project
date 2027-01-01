import 'package:flutter/material.dart';
import 'package:stitchflow/core/router/routes.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/utils/format.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';
import 'package:stitchflow/injection.dart';

class CustomersTab extends StatelessWidget {
  const CustomersTab({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: DI.customers,
        builder: (_, __) => Tab_([
          Text('Customers', style: serif(20)),
          gap(12),
          gap(12),
          Field('Search by name or phone', onChanged: DI.customers.search),
          gap(12),
          if (DI.customers.visible.isEmpty)
            Center(
              child: Text(
                'No customers found. Add your first customer!',
                style: sans(13, c: C.mt),
              ),
            ),
          for (final c in DI.customers.visible)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GestureDetector(
                onTap: () => Navigator.pushNamed(
                  context,
                  Routes.customer,
                  arguments: c,
                ),
                child: Box(Row(children: [
                  Avatar(initials(c.name)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.name, style: sans(13, w: FontWeight.w700)),
                        Text(c.phone, style: sans(12, c: C.mt)),
                        Text(c.address,
                            style: sans(11, c: C.mt),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  Text('${c.orderCount} orders', style: sans(12, c: C.mt)),
                ])),
              ),
            ),
        ]),
      );
}
