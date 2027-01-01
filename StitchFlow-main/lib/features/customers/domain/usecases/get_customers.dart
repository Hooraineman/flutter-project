import 'package:stitchflow/core/usecase/usecase.dart';
import 'package:stitchflow/features/customers/domain/entities/customer.dart';
import 'package:stitchflow/features/customers/domain/repositories/customer_repository.dart';

class GetCustomers implements UseCase<List<Customer>, NoParams> {
  final CustomerRepository _repo;
  GetCustomers(this._repo);
  @override
  Future<List<Customer>> call(NoParams _) => _repo.getCustomers();
}
