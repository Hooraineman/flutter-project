import 'package:stitchflow/features/customers/domain/entities/customer.dart';

class CustomerModel extends Customer {
  const CustomerModel({
    super.id,
    required super.name,
    required super.phone,
    required super.address,
    required super.orderCount,
    required super.measurements,
  });

  factory CustomerModel.from(Customer customer) => CustomerModel(
        id: customer.id,
        name: customer.name,
        phone: customer.phone,
        address: customer.address,
        orderCount: customer.orderCount,
        measurements: customer.measurements,
      );

  factory CustomerModel.fromJson(Map<String, dynamic> j) => CustomerModel(
        id: j['id'] ?? '',
        name: j['name'],
        phone: j['phone'],
        address: j['address'],
        orderCount: j['orderCount'] ?? 0,
        measurements: Map<String, int>.from(j['measurements'] ?? {}),
      );
}