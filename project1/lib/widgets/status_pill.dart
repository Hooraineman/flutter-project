import 'package:flutter/material.dart';

import '../theme.dart';

enum OrderStatus { cutting, stitching, ready, overdue, delivered }

class StatusPill extends StatelessWidget {
  const StatusPill(this.status, {super.key});
  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    late final String label;
    late final Color bg;
    late final Color fg;
    switch (status) {
      case OrderStatus.cutting:
        label = 'Cutting';
        bg = const Color(0xFFF3E3C3);
        fg = const Color(0xFF7A4E10);
      case OrderStatus.stitching:
        label = 'Stitching';
        bg = const Color(0xFFDCE7F1);
        fg = const Color(0xFF2F5476);
      case OrderStatus.ready:
        label = 'Ready';
        bg = const Color(0xFFD5E6D3);
        fg = const Color(0xFF2F5B3A);
      case OrderStatus.overdue:
        label = 'Overdue';
        bg = const Color(0xFFF9D9D5);
        fg = const Color(0xFFB42318);
      case OrderStatus.delivered:
        label = 'Delivered';
        bg = const Color(0xFFD5E6D3);
        fg = const Color(0xFF2F5B3A);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: body(11, weight: FontWeight.w500, color: fg)),
    );
  }
}
