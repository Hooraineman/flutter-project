import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/common.dart';
import 'customers_screen.dart';
import 'home_screen.dart';
import 'new_order_screen.dart';
import 'orders_screen.dart';

/// Holds the bottom navigation: Home, Customers, Orders, Profile.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _pages = [
    HomeScreen(),
    CustomersScreen(),
    OrdersScreen(),
    _ProfileTab(),
  ];

  void _onFab() {
    if (_index == 2) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const NewOrderScreen()),
      );
    } else {
      showSoon(context, 'Add customer');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(index: _index, children: _pages),
      ),
      floatingActionButton: (_index == 1 || _index == 2)
          ? FloatingActionButton(
              onPressed: _onFab,
              backgroundColor: AppColors.rose,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.add, size: 26),
            )
          : null,
      bottomNavigationBar: AppBottomNav(
        index: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Avatar('AT', size: 72),
          const SizedBox(height: 12),
          Text('Ahmed Tailors', style: heading(20)),
          const SizedBox(height: 4),
          Text('Profile screen will be added in Week 13',
              style: body(13, color: AppColors.muted)),
        ],
      ),
    );
  }
}
