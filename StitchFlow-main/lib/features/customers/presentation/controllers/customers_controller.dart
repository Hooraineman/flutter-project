import 'package:flutter/foundation.dart';
import 'package:stitchflow/core/usecase/usecase.dart';
import 'package:stitchflow/features/customers/domain/entities/customer.dart';
import 'package:stitchflow/features/customers/domain/usecases/get_customers.dart';
import 'package:stitchflow/features/customers/domain/usecases/add_customer.dart';

class CustomersController extends ChangeNotifier {
  final GetCustomers _getCustomers;
  final AddCustomer _addCustomer;

  CustomersController(this._getCustomers, this._addCustomer);

  List<Customer> _all = [];
  String query = '';

  List<Customer> get visible {
    final q = query.toLowerCase();

    return _all.where((c) =>
        c.name.toLowerCase().contains(q) ||
        c.phone.replaceAll(' ', '').contains(q.replaceAll(' ', ''))).toList();
  }

  Future<void> load() async {
    _all = await _getCustomers(const NoParams());
    notifyListeners();
  }

  Future<void> add(Customer customer) async {
    await _addCustomer(customer);
    await load();
  }

  void search(String q) {
    query = q.trim();
    notifyListeners();
  }
}