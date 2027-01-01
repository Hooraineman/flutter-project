import 'package:stitchflow/features/orders/domain/entities/order.dart';

class OrderModel extends Order {
  const OrderModel({
    required super.id,
    required super.customer,
    required super.garment,
    required super.quantity,
    required super.total,
    required super.advance,
    required super.due,
    required super.status,
    super.customerId,
    super.fabric,
    super.notes,
  });

  factory OrderModel.from(Order o, {String? id}) => OrderModel(
        id: id ?? o.id,
        customer: o.customer,
        customerId: o.customerId,
        garment: o.garment,
        quantity: o.quantity,
        total: o.total,
        advance: o.advance,
        due: o.due,
        status: o.status,
        fabric: o.fabric,
        notes: o.notes,
      );

  factory OrderModel.fromJson(Map<String, dynamic> j) => OrderModel(
        id: j['id'],
        customer: j['customer'],
        customerId: j['customerId'] ?? '',
        garment: j['garment'],
        quantity: j['quantity'],
        total: j['total'],
        advance: j['advance'],
        due: DateTime.parse(j['due']),
        status: OrderStatus.values.byName(j['status']),
        fabric: j['fabric'] ?? '',
        notes: j['notes'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'customer': customer,
        'customerId': customerId,
        'garment': garment,
        'quantity': quantity,
        'total': total,
        'advance': advance,
        'due': due.toIso8601String(),
        'status': status.name,
        'fabric': fabric,
        'notes': notes,
      };
}