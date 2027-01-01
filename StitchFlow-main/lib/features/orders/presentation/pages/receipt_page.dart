import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/utils/format.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';
import 'package:stitchflow/features/orders/domain/entities/order.dart';

class ReceiptPage extends StatelessWidget {
  const ReceiptPage({super.key});

  Widget ln(String l, String r, {bool muted = false, bool total = false}) {
    final st = sans(total ? 14 : 12,
        c: total ? C.sd : (muted ? C.mt : C.ink),
        w: total ? FontWeight.w700 : FontWeight.w400);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(l, style: st),
        Text(r, style: st.copyWith(color: total ? C.sd : C.ink))
      ]),
    );
  }

  Widget hr() => const Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Divider(height: 1, color: Color(0xFFE7CFC6)));

  @override
  Widget build(BuildContext context) {
    final o = ModalRoute.of(context)!.settings.arguments as Order;
    return Pg(title: 'Receipt', children: [
      Box(
        Column(children: [
          Text('Ahmed Tailors', style: serif(20, c: C.sd)),
          Text('Saddar Road, Peshawar', style: sans(12, c: C.mt)),
          hr(),
          ln('Receipt', o.id, muted: true),
          ln('Customer', o.customer, muted: true),
          ln('Date', fmtDateY(DateTime.now()), muted: true),
          ln('Delivery date', fmtDateY(o.due), muted: true),
          ln('Status', o.status.label, muted: true),
          hr(),
          ln(o.item, fmtMoney(o.total)),
          ln('Fabric', o.fabric.isEmpty ? 'Not specified' : o.fabric,
              muted: true),
          if (o.notes.isNotEmpty) ln('Notes', o.notes, muted: true),
          hr(),
          ln('Subtotal', fmtMoney(o.total), muted: true),
          ln('Advance paid', '− ${fmtMoney(o.advance)}', muted: true),
          ln('Balance due', '₨ ${fmtMoney(o.balance)}', total: true),
          hr(),
          Text('Thank you for your trust',
              style: GoogleFonts.fraunces(
                  fontSize: 16, fontStyle: FontStyle.italic, color: C.ink)),
        ]),
        pad: const EdgeInsets.all(18),
        r: 20,
      ),
      gap(20),
      Btn('Share as PDF', () => toast(context, 'PDF export coming soon')),
    ]);
  }
}
