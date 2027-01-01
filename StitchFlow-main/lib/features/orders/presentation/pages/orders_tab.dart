import 'package:flutter/material.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';
import 'package:stitchflow/features/orders/domain/entities/order.dart';
import 'package:stitchflow/features/orders/presentation/widgets/order_card.dart';
import 'package:stitchflow/injection.dart';

class OrdersTab extends StatelessWidget {
  const OrdersTab({super.key});
  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: DI.orders,
        builder: (_, __) {
          final f = DI.orders.filter;
          return Tab_([
            Text('Orders', style: serif(20)),
            gap(12),
            Wrap(spacing: 6, children: [
              for (final s in [null, OrderStatus.cutting, OrderStatus.stitching, OrderStatus.ready])
                ChoiceChip(
                  label: Text(s?.label ?? 'All', style: sans(12, c: f == s ? Colors.white : C.ink)),
                  selected: f == s,
                  showCheckmark: false,
                  selectedColor: C.sd,
                  backgroundColor: Colors.white,
                  side: BorderSide.none,
                  shape: const StadiumBorder(),
                  onSelected: (_) => DI.orders.setFilter(s),
                ),
            ]),
            gap(12),
            ...DI.orders.visible.map(OrderCard.new),
          ]);
        },
      );
}
