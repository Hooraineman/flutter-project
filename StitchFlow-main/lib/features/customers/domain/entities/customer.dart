class Customer {
  final String id, name, phone, address;
  final int orderCount;
  final Map<String, int> measurements; // inches
  const Customer({
    this.id = '',
    required this.name,
    required this.phone,
    required this.address,
    required this.orderCount,
    required this.measurements,
  });
}
