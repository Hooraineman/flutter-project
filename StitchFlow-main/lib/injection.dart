import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:stitchflow/features/auth/data/datasources/auth_data_source.dart';
import 'package:stitchflow/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:stitchflow/features/auth/domain/usecases/auth_usecases.dart';
import 'package:stitchflow/features/auth/presentation/controllers/auth_controller.dart';

import 'package:stitchflow/features/customers/data/datasources/customer_data_source.dart';
import 'package:stitchflow/features/customers/data/repositories/customer_repository_impl.dart';
import 'package:stitchflow/features/customers/domain/usecases/get_customers.dart';
import 'package:stitchflow/features/customers/presentation/controllers/customers_controller.dart';

import 'package:stitchflow/features/home/domain/usecases/get_dashboard_summary.dart';
import 'package:stitchflow/features/home/presentation/controllers/dashboard_controller.dart';

import 'package:stitchflow/features/orders/data/datasources/order_data_source.dart';
import 'package:stitchflow/features/orders/data/repositories/order_repository_impl.dart';
import 'package:stitchflow/features/orders/domain/usecases/order_usecases.dart';
import 'package:stitchflow/features/orders/presentation/controllers/orders_controller.dart';
import 'package:stitchflow/features/customers/domain/usecases/add_customer.dart';
import 'package:stitchflow/features/orders/domain/repositories/order_repository.dart';
import 'package:stitchflow/features/orders/domain/entities/order.dart';

String _uid() {
  final user = FirebaseAuth.instance.currentUser;

  if (user == null) {
    throw StateError('User is not logged in.');
  }

  return user.uid;
}

class DI {
  static late final OrderRepository _orderRepo;
  static late final AuthController auth;
  static late final OrdersController orders;
  static late final CustomersController customers;
  static late final DashboardController dashboard;

  static void init() {
    final authRepo = AuthRepositoryImpl(
      FirebaseAuthDataSource(FirebaseAuth.instance),
    );

    _orderRepo = OrderRepositoryImpl(
      FirestoreOrderDataSource(FirebaseFirestore.instance, _uid),
    );

    final customerRepo = CustomerRepositoryImpl(
      FirestoreCustomerDataSource(FirebaseFirestore.instance, _uid),
    );

    auth = AuthController(
      SignIn(authRepo),
      SignUp(authRepo),
      SendResetLink(authRepo),
      ResetPassword(authRepo),
    );

    dashboard = DashboardController(GetDashboardSummary(_orderRepo));

    orders = OrdersController(
      GetOrders(_orderRepo),
      AddOrder(_orderRepo),
      onChanged: () {
        customers.load();
        dashboard.load();
      },
    );

    customers = CustomersController(
      GetCustomers(customerRepo),
      AddCustomer(customerRepo),
    );
  }

  static Future<void> loadAll() async {
    if (FirebaseAuth.instance.currentUser == null) {
      throw StateError('User must be logged in before loading data.');
    }

    await _seedDemoData();

    await Future.wait([
      orders.load(),
      customers.load(),
      dashboard.load(),
    ]);
  }

  static Future<void> _seedDemoData() async {
    final db = FirebaseFirestore.instance;
    final userId = _uid();
    final customersRef =
        db.collection('users').doc(userId).collection('customers');
    final ordersRef = db.collection('users').doc(userId).collection('orders');

    final customerSnapshot = await customersRef.limit(1).get();
    final Map<String, String> customerIds = {};

    if (customerSnapshot.docs.isEmpty) {
      final demoCustomers = [
        {
          'name': 'Ayesha Khan',
          'phone': '0300 1234567',
          'address': 'House 42, University Road, Peshawar',
          'orderCount': 2,
          'measurements': {
            'Chest': 36,
            'Waist': 30,
            'Shoulder': 15,
            'Sleeve': 23,
            'Neck': 14,
            'Length': 42,
          },
        },
        {
          'name': 'Sara Ahmed',
          'phone': '0312 9876543',
          'address': 'Flat 8, Block C, Hayatabad',
          'orderCount': 1,
          'measurements': {
            'Chest': 38,
            'Waist': 32,
            'Shoulder': 16,
            'Sleeve': 24,
            'Neck': 15,
            'Length': 44,
          },
        },
        {
          'name': 'Zara Malik',
          'phone': '0333 4455667',
          'address': 'Street 12, Saddar, Peshawar',
          'orderCount': 1,
          'measurements': {
            'Chest': 34,
            'Waist': 28,
            'Shoulder': 14,
            'Sleeve': 22,
            'Neck': 13,
            'Length': 40,
          },
        },
      ];

      final batch = db.batch();
      for (final customer in demoCustomers) {
        final doc = customersRef.doc();
        customerIds[customer['name'] as String] = doc.id;
        batch.set(doc, {...customer, 'id': doc.id});
      }
      await batch.commit();
    } else {
      final allCustomers = await customersRef.get();
      for (final doc in allCustomers.docs) {
        final name = (doc.data()['name'] ?? '').toString();
        if (name.isNotEmpty) customerIds[name] = doc.id;
      }
    }

    final orderSnapshot = await ordersRef.limit(1).get();
    if (orderSnapshot.docs.isEmpty && customerIds.isNotEmpty) {
      final now = DateTime.now();
      final entries = [
        (
          customer: 'Ayesha Khan',
          garment: 'Shalwar kameez',
          fabric: 'Lawn',
          quantity: 2,
          total: 8500,
          advance: 3000,
          due: now.add(const Duration(days: 3)),
          status: OrderStatus.stitching,
          notes: 'Pink embroidered neck and straight sleeves',
        ),
        (
          customer: 'Sara Ahmed',
          garment: 'Suit',
          fabric: 'Silk',
          quantity: 1,
          total: 12000,
          advance: 5000,
          due: now.add(const Duration(days: 5)),
          status: OrderStatus.cutting,
          notes: 'Formal green suit with pearl detailing',
        ),
        (
          customer: 'Zara Malik',
          garment: 'Shirt',
          fabric: 'Cotton',
          quantity: 3,
          total: 6000,
          advance: 2000,
          due: now.add(const Duration(days: 7)),
          status: OrderStatus.ready,
          notes: 'Simple everyday shirts',
        ),
        (
          customer: 'Ayesha Khan',
          garment: 'Pant',
          fabric: 'Khaddar',
          quantity: 2,
          total: 4000,
          advance: 4000,
          due: now.subtract(const Duration(days: 2)),
          status: OrderStatus.delivered,
          notes: 'Plain tailoring',
        ),
      ];

      final batch = db.batch();
      for (var i = 0; i < entries.length; i++) {
        final entry = entries[i];
        final customerId = customerIds[entry.customer];
        if (customerId == null) continue;

        final doc = ordersRef.doc();
        batch.set(doc, {
          'id': doc.id,
          'customer': entry.customer,
          'customerId': customerId,
          'garment': entry.garment,
          'fabric': entry.fabric,
          'notes': entry.notes,
          'quantity': entry.quantity,
          'total': entry.total,
          'advance': entry.advance,
          'due': entry.due.toIso8601String(),
          'status': entry.status.name,
          'createdAt': Timestamp.fromDate(
            now.subtract(Duration(days: i + 1)),
          ),
        });
      }
      await batch.commit();
    }
  }
}
