import 'package:flutter/material.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/utils/format.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';
import 'package:stitchflow/features/customers/domain/entities/customer.dart';
import 'package:stitchflow/injection.dart';

class AddCustomerPage extends StatefulWidget {
  const AddCustomerPage({super.key});

  @override
  State<AddCustomerPage> createState() => _AddCustomerPageState();
}

class _AddCustomerPageState extends State<AddCustomerPage> {
  final name = TextEditingController();
  final phone = TextEditingController();
  final address = TextEditingController();

  final measurements = {
    'Chest': TextEditingController(),
    'Waist': TextEditingController(),
    'Shoulder': TextEditingController(),
    'Sleeve': TextEditingController(),
    'Neck': TextEditingController(),
    'Length': TextEditingController(),
  };

  bool saving = false;

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    address.dispose();

    for (final c in measurements.values) {
      c.dispose();
    }

    super.dispose();
  }

  Future<void> _saveCustomer() async {
    if (name.text.trim().isEmpty ||
        phone.text.trim().isEmpty ||
        address.text.trim().isEmpty) {
      toast(context, 'Please enter name, phone and address.');
      return;
    }

    setState(() => saving = true);

    try {
      final customer = Customer(
        name: name.text.trim(),
        phone: phone.text.trim(),
        address: address.text.trim(),
        orderCount: 0,
        measurements: {
          for (final entry in measurements.entries)
            entry.key: int.tryParse(entry.value.text.trim()) ?? 0,
        },
      );

      await DI.customers.add(customer);

      if (!mounted) return;

      toast(context, 'Customer added successfully!');
      Navigator.pop(context);
      } catch (e) {
  debugPrint('ADD CUSTOMER ERROR: $e');

  if (!mounted) return;
  toast(context, 'Could not save customer: $e');
}
     finally {
      if (mounted) {
        setState(() => saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) => Pg(
        title: 'Add Customer',
        children: [
          Text('Customer Information', style: serif(18)),
          gap(14),

          Field('Full Name', ctrl: name),
          gap(12),

          Field('Phone Number', ctrl: phone, type: TextInputType.phone),
          gap(12),

          Field('Address', ctrl: address),
          gap(22),

          Text('Measurements (inches)', style: serif(18)),
          gap(12),

          for (final entry in measurements.entries) ...[
            Field(
              entry.key,
              ctrl: entry.value,
              type: TextInputType.number,
            ),
            gap(12),
          ],

          gap(12),

          Btn(
            saving ? 'Saving...' : 'Save Customer',
            saving ? () {} : _saveCustomer,
          ),
        ],
      );
}