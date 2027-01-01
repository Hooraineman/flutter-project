import 'package:flutter/foundation.dart';
import 'package:stitchflow/core/error/failure.dart';
import 'package:stitchflow/core/usecase/usecase.dart';
import 'package:stitchflow/features/orders/domain/entities/order.dart';
import 'package:stitchflow/features/orders/domain/usecases/order_usecases.dart';

class OrdersController extends ChangeNotifier {
  final GetOrders _getOrders;
  final AddOrder _addOrder;
  final VoidCallback? onChanged;
  OrdersController(this._getOrders, this._addOrder, {this.onChanged});

  List<Order> items = [];
  OrderStatus? filter;

  List<Order> get visible => filter == null ? items : items.where((o) => o.status == filter).toList();
  List<Order> forCustomer(String name) => items.where((o) => o.customer == name).toList();

  Future<void> load() async {
    items = await _getOrders(const NoParams());
    notifyListeners();
  }

  void setFilter(OrderStatus? s) {
    filter = s;
    notifyListeners();
  }

  /// Returns an error message, or null on success.
  Future<String?> add(Order o) async {
    try {
      await _addOrder(o);
      await load();
      onChanged?.call();
      return null;
    } on Failure catch (e) {
      return e.message;
    }
  }
}
