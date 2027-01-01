import 'package:stitchflow/features/customers/data/datasources/customer_data_source.dart';
import 'package:stitchflow/features/customers/data/models/customer_model.dart';
import 'package:stitchflow/features/customers/domain/entities/customer.dart';
import 'package:stitchflow/features/customers/domain/repositories/customer_repository.dart';

class CustomerRepositoryImpl implements CustomerRepository {
  final CustomerDataSource _ds;

  CustomerRepositoryImpl(this._ds);

  @override
  Future<List<Customer>> getCustomers() => _ds.fetch();

  @override
  Future<void> addCustomer(Customer customer) =>
      _ds.insert(CustomerModel.from(customer));
}