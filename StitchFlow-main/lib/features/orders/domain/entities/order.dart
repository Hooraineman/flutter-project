enum OrderStatus {
  cutting('Cutting'),
  stitching('Stitching'),
  ready('Ready'),
  overdue('Overdue'),
  delivered('Delivered');

  final String label;
  const OrderStatus(this.label);
}

class Order {
  final String id, customer, customerId, garment, fabric, notes;
  final int quantity, total, advance;
  final DateTime due;
  final OrderStatus status;

  const Order({
    required this.id,
    required this.customer,
    required this.garment,
    required this.quantity,
    required this.total,
    required this.advance,
    required this.due,
    required this.status,
    this.customerId = '',
    this.fabric = '',
    this.notes = '',
  });

  String get item => '$garment × $quantity';
  int get balance => total - advance;
}
