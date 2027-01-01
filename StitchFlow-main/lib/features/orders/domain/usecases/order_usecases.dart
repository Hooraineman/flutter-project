import 'package:stitchflow/core/error/failure.dart';
import 'package:stitchflow/core/usecase/usecase.dart';
import 'package:stitchflow/features/orders/domain/entities/order.dart';
import 'package:stitchflow/features/orders/domain/repositories/order_repository.dart';

class GetOrders implements UseCase<List<Order>, NoParams> {
  final OrderRepository _repo;
  GetOrders(this._repo);
  @override
  Future<List<Order>> call(NoParams _) => _repo.getOrders();
}

class AddOrder implements UseCase<void, Order> {
  final OrderRepository _repo;
  AddOrder(this._repo);
  @override
  Future<void> call(Order o) {
    if (o.customer.isEmpty) throw const Failure('Enter the customer name');
    if (o.quantity < 1) throw const Failure('Quantity must be at least 1');
    if (o.total <= 0) throw const Failure('Enter the total amount');
    if (o.advance > o.total) throw const Failure('Advance cannot exceed the total');
    return _repo.addOrder(o);
  }
}
