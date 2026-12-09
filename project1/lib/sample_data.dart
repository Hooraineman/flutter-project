import 'widgets/status_pill.dart';

/// Sample data only. Real data comes in Week 13.
class Customer {
  const Customer(this.name, this.phone, this.orders, this.address);
  final String name;
  final String phone;
  final int orders;
  final String address;

  String get initials {
    final parts = name.split(' ');
    return parts.length > 1 ? '${parts[0][0]}${parts[1][0]}' : parts[0][0];
  }
}

class OrderItem {
  const OrderItem(this.id, this.customer, this.detail, this.status);
  final String id;
  final String customer;
  final String detail;
  final OrderStatus status;
}

const sampleCustomers = [
  Customer('Sara Khan', '0300 1234567', 6, 'University Town, Peshawar'),
  Customer('Bilal Ahmed', '0321 7654321', 3, 'Hayatabad, Peshawar'),
  Customer('Hamza Raza', '0333 9988776', 9, 'Saddar, Peshawar'),
  Customer('Zainab Fatima', '0345 1122334', 2, 'Gulbahar, Peshawar'),
];

const sampleOrders = [
  OrderItem('#1042', 'Sara Khan', 'Shalwar kameez × 2 · due 30 Nov',
      OrderStatus.stitching),
  OrderItem('#1041', 'Bilal Ahmed', 'Suit, 2 piece · due 28 Nov',
      OrderStatus.ready),
  OrderItem('#1039', 'Hamza Raza', 'Waistcoat · due 24 Nov',
      OrderStatus.overdue),
  OrderItem('#1038', 'Zainab Fatima', 'Kurta · due 2 Dec',
      OrderStatus.cutting),
];

const sampleMeasurements = {
  'Chest': '36',
  'Waist': '30',
  'Shoulder': '15',
  'Sleeve': '22',
  'Neck': '14',
  'Length': '40',
};
