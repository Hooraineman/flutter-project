import 'package:stitchflow/features/orders/data/datasources/order_data_source.dart';
import 'package:stitchflow/features/orders/data/models/order_model.dart';
import 'package:stitchflow/features/orders/domain/entities/order.dart';
import 'package:stitchflow/features/orders/domain/repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderDataSource _ds;

  OrderRepositoryImpl(this._ds);

  @override
  Future<List<Order>> getOrders() => _ds.fetch();

  @override
  Future<void> addOrder(Order order) => _ds.insert(OrderModel.from(order));

  @override
  Future<void> migrateLegacyOrders() => _ds.migrateLegacyOrders();
}
