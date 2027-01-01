import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:stitchflow/features/orders/data/models/order_model.dart';
import 'package:stitchflow/features/orders/domain/entities/order.dart';

abstract class OrderDataSource {
  Future<List<OrderModel>> fetch();
  Future<void> insert(OrderModel order);
  Future<void> migrateLegacyOrders();
}

class FirestoreOrderDataSource implements OrderDataSource {
  final FirebaseFirestore _db;
  final String Function() _uid;

  FirestoreOrderDataSource(this._db, this._uid);

  CollectionReference<Map<String, dynamic>> get _col =>
      _db.collection('users').doc(_uid()).collection('orders');

  CollectionReference<Map<String, dynamic>> get _customers =>
      _db.collection('users').doc(_uid()).collection('customers');

  @override
  Future<List<OrderModel>> fetch() async {
    final snap = await _col.get();

    final docs = snap.docs.toList();

    docs.sort((a, b) {
      final aDate = a.data()['createdAt'] is Timestamp
          ? (a.data()['createdAt'] as Timestamp).toDate()
          : DateTime.fromMillisecondsSinceEpoch(0);

      final bDate = b.data()['createdAt'] is Timestamp
          ? (b.data()['createdAt'] as Timestamp).toDate()
          : DateTime.fromMillisecondsSinceEpoch(0);

      return bDate.compareTo(aDate);
    });

    return docs
        .map((d) => OrderModel.fromJson({
              ...d.data(),
              'id': d.id,
            }))
        .toList();
  }

  @override
  Future<void> insert(OrderModel order) async {
    if (order.customerId.isEmpty) {
      throw StateError('Please select a valid customer.');
    }

    final orderDoc = _col.doc();
    final customerDoc = _customers.doc(order.customerId);

    final data = order.toJson()
      ..['id'] = orderDoc.id
      ..['createdAt'] = FieldValue.serverTimestamp();

    await _db.runTransaction((transaction) async {
      final customerSnapshot = await transaction.get(customerDoc);

      if (!customerSnapshot.exists) {
        throw StateError('Selected customer does not exist.');
      }

      transaction.set(orderDoc, data);

      transaction.update(customerDoc, {
        'orderCount': FieldValue.increment(1),
      });
    });
  }

  @override
  Future<void> migrateLegacyOrders() async {
    final customerSnapshot = await _customers.get();
    final orderSnapshot = await _col.get();

    final customerIds = <String>{};
    final customerNames = <String, List<String>>{};

    final counts = <String, int>{};

    for (final customer in customerSnapshot.docs) {
      customerIds.add(customer.id);
      counts[customer.id] = 0;

      final name = (customer.data()['name'] ?? '')
          .toString()
          .trim()
          .toLowerCase();

      customerNames.putIfAbsent(name, () => []).add(customer.id);
    }

    final batchOperations = <void Function(WriteBatch)>[];

    for (final order in orderSnapshot.docs) {
      final data = order.data();

      final existingId = (data['customerId'] ?? '').toString();

      String? matchedId;

      if (customerIds.contains(existingId)) {
        matchedId = existingId;
      } else {
        final name = (data['customer'] ?? '')
            .toString()
            .trim()
            .toLowerCase();

        final matches = customerNames[name];

        if (matches != null && matches.length == 1) {
          matchedId = matches.first;

          batchOperations.add((batch) {
            batch.update(order.reference, {
              'customerId': matchedId,
            });
          });
        }
      }

      if (matchedId != null) {
        counts[matchedId] = (counts[matchedId] ?? 0) + 1;
      }
    }

    for (final entry in counts.entries) {
      batchOperations.add((batch) {
        batch.update(_customers.doc(entry.key), {
          'orderCount': entry.value,
        });
      });
    }

    for (var i = 0; i < batchOperations.length; i += 450) {
      final batch = _db.batch();

      final end = (i + 450 < batchOperations.length)
          ? i + 450
          : batchOperations.length;

      for (var j = i; j < end; j++) {
        batchOperations[j](batch);
      }

      await batch.commit();
    }
  }
}

class InMemoryOrderDataSource implements OrderDataSource {
  @override
  Future<List<OrderModel>> fetch() async => [];

  @override
  Future<void> insert(OrderModel order) async {}

  @override
  Future<void> migrateLegacyOrders() async {}
}
