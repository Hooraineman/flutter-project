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

 
  await Future.wait([
    orders.load(),
    customers.load(),
    dashboard.load(),
  ]);
}}