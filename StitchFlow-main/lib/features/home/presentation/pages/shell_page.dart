import 'package:flutter/material.dart';
import 'package:stitchflow/core/router/routes.dart';
import 'package:stitchflow/features/customers/presentation/pages/customers_tab.dart';
import 'package:stitchflow/features/home/presentation/pages/home_tab.dart';
import 'package:stitchflow/features/orders/presentation/pages/orders_tab.dart';
import 'package:stitchflow/features/profile/presentation/pages/profile_tab.dart';
import 'package:stitchflow/core/theme/app_theme.dart';

class ShellPage extends StatefulWidget {
  const ShellPage({super.key});
  @override
  State<ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends State<ShellPage> {
  int i = 0;
  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(child: IndexedStack(index: i, children: const [HomeTab(), CustomersTab(), OrdersTab(), ProfileTab()])),
        floatingActionButton: (i == 1 || i == 2)
    ? FloatingActionButton(
        backgroundColor: C.sd,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        onPressed: () => Navigator.pushNamed(
          context,
          i == 1 ? Routes.addCustomer : Routes.newOrder,
        ),
        child: const Icon(Icons.add),
      )
    : null,
        bottomNavigationBar: NavigationBar(
  selectedIndex: i,
  onDestinationSelected: (v) => setState(() => i = v),
  backgroundColor: Colors.white,
  indicatorColor: const Color(0xFFF3D9D5),
  labelTextStyle: WidgetStateProperty.resolveWith((s) => sans(12,
      c: s.contains(WidgetState.selected) ? C.sd : C.mt,
      w: s.contains(WidgetState.selected) ? FontWeight.w600 : FontWeight.w400)),
  destinations: const [
    NavigationDestination(
        icon: Icon(Icons.home_outlined),
        selectedIcon: Icon(Icons.home, color: C.sd),
        label: 'Home'),
    NavigationDestination(
        icon: Icon(Icons.people_outline),
        selectedIcon: Icon(Icons.people, color: C.sd),
        label: 'Customers'),
    NavigationDestination(
        icon: Icon(Icons.receipt_long_outlined),
        selectedIcon: Icon(Icons.receipt_long, color: C.sd),
        label: 'Orders'),
    NavigationDestination(
        icon: Icon(Icons.person_outline),
        selectedIcon: Icon(Icons.person, color: C.sd),
        label: 'Profile'),
  ],
),
  );
}