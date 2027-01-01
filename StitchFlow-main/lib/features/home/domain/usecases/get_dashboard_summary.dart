import 'package:stitchflow/core/usecase/usecase.dart';
import 'package:stitchflow/features/home/domain/entities/dashboard_summary.dart';
import 'package:stitchflow/features/orders/domain/entities/order.dart';
import 'package:stitchflow/features/orders/domain/repositories/order_repository.dart';

class GetDashboardSummary implements UseCase<DashboardSummary, NoParams> {
  final OrderRepository _orders;
  GetDashboardSummary(this._orders);

  @override
  Future<DashboardSummary> call(NoParams _) async {
    final all = await _orders.getOrders();
    final now = DateTime.now();
    bool open(Order o) => o.status != OrderStatus.delivered;
    return DashboardSummary(
      dueToday: all.where((o) => open(o) && o.due.year == now.year && o.due.month == now.month && o.due.day == now.day).length,
      pending: all.where((o) => open(o) && o.status != OrderStatus.ready).length,
      ready: all.where((o) => o.status == OrderStatus.ready).length,
      monthRevenue: all.where((o) => o.due.year == now.year && o.due.month == now.month).fold(0, (s, o) => s + o.total),
    );
  }
}
