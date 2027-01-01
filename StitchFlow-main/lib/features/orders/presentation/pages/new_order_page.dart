import 'package:flutter/material.dart';
import 'package:stitchflow/core/theme/app_theme.dart';
import 'package:stitchflow/core/utils/format.dart';
import 'package:stitchflow/core/widgets/common_widgets.dart';
import 'package:stitchflow/features/orders/domain/entities/order.dart';
import 'package:stitchflow/injection.dart';

class NewOrderPage extends StatefulWidget {
  const NewOrderPage({super.key});
  @override
  State<NewOrderPage> createState() => _NewOrderPageState();
}

class _NewOrderPageState extends State<NewOrderPage> {
  String? selectedCustomerId;
  final customer = TextEditingController(), fabric = TextEditingController(), notes = TextEditingController();
  final qty = TextEditingController(text: '1'), total = TextEditingController(), advance = TextEditingController();
  final dateCtrl = TextEditingController();
  String garment = 'Shalwar kameez';
  DateTime due = DateTime.now().add(const Duration(days: 7));

  @override
  void initState() {
    super.initState();
    dateCtrl.text = fmtDateY(due);
  }

  @override
  void dispose() {
    for (final c in [customer, fabric, notes, qty, total, advance, dateCtrl]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
        context: context, initialDate: due, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
    if (d != null) setState(() => dateCtrl.text = fmtDateY(due = d));
  }

  Future<void> _save() async {
    if (selectedCustomerId == null) {
  toast(context, 'Please select a customer.');
  return;
}
    final err = await DI.orders.add(Order(
      id: '',
      customer: customer.text.trim(),
      customerId: selectedCustomerId ?? '',
      garment: garment,
      quantity: int.tryParse(qty.text) ?? 0,
      fabric: fabric.text.trim(),
      notes: notes.text.trim(),
      due: due,
      total: int.tryParse(total.text) ?? 0,
      advance: int.tryParse(advance.text) ?? 0,
      status: OrderStatus.cutting,
    ));
    if (!mounted) return;
    err == null ? Navigator.pop(context) : toast(context, err);
  }

  @override
  Widget build(BuildContext context) => Pg(title: 'New order', children: [
        DropdownButtonFormField<String>(
  value: selectedCustomerId,
  decoration: const InputDecoration(
    labelText: 'Select Customer',
    border: OutlineInputBorder(),
  ),
  items: DI.customers.visible.map((c) {
    return DropdownMenuItem<String>(
      value: c.id,
      child: Text(c.name),
    );
  }).toList(),
  onChanged: (value) {
    setState(() {
      selectedCustomerId = value;
      customer.text = DI.customers.visible
          .firstWhere((c) => c.id == value)
          .name;
    });
  },
),
        gap(14),
        Text('Garment', style: sans(12, c: C.mt)),
        gap(6),
        Wrap(spacing: 6, runSpacing: 6, children: [
          for (final s in ['Shalwar kameez', 'Shirt', 'Pant', 'Suit'])
            ChoiceChip(
              label: Text(s, style: sans(12, c: garment == s ? Colors.white : C.ink)),
              selected: garment == s,
              showCheckmark: false,
              selectedColor: C.sd,
              backgroundColor: Colors.white,
              side: BorderSide.none,
              shape: const StadiumBorder(),
              onSelected: (_) => setState(() => garment = s),
            ),
        ]),
        gap(14),
        Row(children: [
          Expanded(child: Field('Fabric', ctrl: fabric)),
          const SizedBox(width: 10),
          Expanded(child: Field('Quantity', ctrl: qty, type: TextInputType.number)),
        ]),
        gap(12),
        GestureDetector(onTap: _pickDate, child: AbsorbPointer(child: Field('Delivery date', ctrl: dateCtrl))),
        gap(12),
        Row(children: [
          Expanded(child: Field('Total (₨)', ctrl: total, type: TextInputType.number)),
          const SizedBox(width: 10),
          Expanded(child: Field('Advance (₨)', ctrl: advance, type: TextInputType.number)),
        ]),
        gap(12),
        Field('Design notes', ctrl: notes),
        gap(22),
        Btn('Save order', _save),
      ]);
}
