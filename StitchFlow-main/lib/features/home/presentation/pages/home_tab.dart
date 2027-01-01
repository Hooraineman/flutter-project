import 'package:flutter/material.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/utils/format.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';
import 'package:stitchflow/features/orders/presentation/widgets/order_card.dart';
import 'package:stitchflow/injection.dart';
import 'package:stitchflow/features/home/presentation/pages/api_practice_page.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  Widget stat(IconData ic, String v, String l, Color bg, Color fg) =>
    Box(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
        child: Icon(ic, size: 18, color: fg),
      ),
      const Spacer(),
      Text(v, style: serif(22)),
      Text(l, style: sans(12, c: C.mt)),
    ]));

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: Listenable.merge([DI.dashboard, DI.orders]),
        builder: (_, __) {
          final s = DI.dashboard.summary;
          return Tab_([
            Row(children: [
              Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Good morning', style: sans(12, c: C.mt)),
                Text('Ahmed Tailors', style: serif(20)),
              ])),
              const Avatar('AT'),
            ]),
            gap(16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.45,
              children: [
                stat(Icons.event_available_outlined, '${s.dueToday}', 'Due today', const Color(0xFFF3E3C3), const Color(0xFF7A4E10)),
                stat(Icons.pending_actions_outlined, '${s.pending}', 'Pending', const Color(0xFFDCE7F1), const Color(0xFF2F5476)),
                stat(Icons.check_circle_outline, '${s.ready}', 'Ready', const Color(0xFFD5E6D3), const Color(0xFF2F5B3A)),
                stat(Icons.account_balance_wallet_outlined, '₨ ${fmtMoney(s.monthRevenue)}', 'This month', const Color(0xFFF7E3DB), const Color(0xFF6B1F2B)),
              ],
            ),
                       gap(20),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: C.sd,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ApiPracticePage()),
                );
              },
              icon: const Icon(Icons.api),
              label: const Text('API Practice'),
            ),
            gap(16),
            Text('Recent orders', style: serif(16)),
            gap(10),
            ...DI.orders.items.take(2).map(OrderCard.new),
          ]);
        },
      );
}