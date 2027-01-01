import 'package:flutter/material.dart';
import 'package:stitchflow/core/router/routes.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/utils/format.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';
import 'package:stitchflow/features/orders/domain/entities/order.dart';

class OrderCard extends StatelessWidget {
  final Order o;
  const OrderCard(this.o, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: GestureDetector(
          onTap: () =>
              Navigator.pushNamed(context, Routes.receipt, arguments: o),
          child: Box(
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(
                  child: Text('${o.id} · ${o.customer}',
                      style: sans(13, w: FontWeight.w700))),
              Pill(o.status.label),
            ]),
            gap(4),
            Text(
              '${o.item}${o.fabric.isEmpty ? '' : ' · ${o.fabric}'}',
              style: sans(12, c: C.mt),
            ),
            gap(2),
            Text('Due ${fmtDate(o.due)} · Balance ₨ ${fmtMoney(o.balance)}',
                style: sans(11, c: C.mt)),
          ])),
        ),
      );
}
