import 'package:stitchflow/core/usecase/usecase.dart';
import 'package:stitchflow/features/customers/domain/entities/customer.dart';
import 'package:stitchflow/features/customers/domain/repositories/customer_repository.dart';

class AddCustomer implements UseCase<void, Customer> {
  final CustomerRepository _repo;

  AddCustomer(this._repo);

  @override
  Future<void> call(Customer customer) {
    return _repo.addCustomer(customer);
  }
}