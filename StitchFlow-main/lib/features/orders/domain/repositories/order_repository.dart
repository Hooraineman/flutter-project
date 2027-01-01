import 'package:stitchflow/features/orders/domain/entities/order.dart';

abstract class OrderRepository {
  Future<List<Order>> getOrders();
  Future<void> addOrder(Order order);
  Future<void> migrateLegacyOrders();
}
