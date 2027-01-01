import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:stitchflow/features/customers/data/models/customer_model.dart';

abstract class CustomerDataSource {
  Future<List<CustomerModel>> fetch();
  Future<void> insert(CustomerModel customer);
}

class FirestoreCustomerDataSource implements CustomerDataSource {
  final FirebaseFirestore _db;
  final String Function() _uid;

  FirestoreCustomerDataSource(this._db, this._uid);

  CollectionReference<Map<String, dynamic>> get _col =>
      _db.collection('users').doc(_uid()).collection('customers');

  @override
  Future<List<CustomerModel>> fetch() async {
    final snap = await _col.orderBy('name').get();

    return snap.docs
        .map((d) => CustomerModel.fromJson({
              ...d.data(),
              'id': d.id,
            }))
        .toList();
  }

  @override
  Future<void> insert(CustomerModel customer) async {
    final doc = _col.doc();

    await doc.set({
      'id': doc.id,
      'name': customer.name,
      'phone': customer.phone,
      'address': customer.address,
      'orderCount': customer.orderCount,
      'measurements': customer.measurements,
    });
  }
}