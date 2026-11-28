import 'package:flutter/material.dart';

import '../data/logistics_store.dart';
import '../models/shipment.dart';
import '../models/vehicle.dart';

class ShipmentFormScreen extends StatefulWidget {
  const ShipmentFormScreen({super.key});

  @override
  State<ShipmentFormScreen> createState() => _ShipmentFormScreenState();
}

class _ShipmentFormScreenState extends State<ShipmentFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _sender = TextEditingController();
  final _receiver = TextEditingController();
  final _phone = TextEditingController();
  final _origin = TextEditingController(text: 'Hà Nội');
  final _destination = TextEditingController();
  final _weight = TextEditingController();
  final _cod = TextEditingController();
  final _note = TextEditingController();
  String? _vehiclePlate;

  @override
  void dispose() {
    for (final c in [
      _sender,
      _receiver,
      _phone,
      _origin,
      _destination,
      _weight,
      _cod,
      _note,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Không được để trống' : null;

  String? _validatePhone(String? v) {
    final phone = v?.trim() ?? '';
    if (phone.isEmpty) return 'Không được để trống';
    if (!RegExp(r'^0\d{9}$').hasMatch(phone)) {
      return 'SĐT gồm 10 số, bắt đầu bằng 0';
    }
    return null;
  }

  String? _validateWeight(String? v) {
    final w = double.tryParse((v ?? '').replaceAll(',', '.'));
    if (w == null || w <= 0) return 'Khối lượng phải lớn hơn 0';
    return null;
  }

  String? _validateCod(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    final n = int.tryParse(v.replaceAll('.', '').trim());
    if (n == null || n < 0) return 'Số tiền không hợp lệ';
    return null;
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final store = LogisticsScope.of(context);
    final shipment = Shipment(
      code: store.nextCode(),
      senderName: _sender.text.trim(),
      receiverName: _receiver.text.trim(),
      receiverPhone: _phone.text.trim(),
      origin: _origin.text.trim(),
      destination: _destination.text.trim(),
      weightKg: double.parse(_weight.text.replaceAll(',', '.')),
      codAmount: int.tryParse(_cod.text.replaceAll('.', '').trim()) ?? 0,
      createdAt: DateTime.now(),
      vehiclePlate: _vehiclePlate,
      note: _note.text.trim(),
    );
    store.addShipment(shipment);
    Navigator.of(context).pop(shipment);
  }

  Widget _field(
    String label,
    TextEditingController c, {
    String? Function(String?)? validator,
    TextInputType? keyboard,
    IconData? icon,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: c,
        validator: validator,
        keyboardType: keyboard,
        maxLines: maxLines,
        textInputAction:
            maxLines == 1 ? TextInputAction.next : TextInputAction.newline,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icon == null ? null : Icon(icon),
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = LogisticsScope.of(context);
    final vehicles = store.vehicles
        .where((v) => v.status != VehicleStatus.maintenance)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Tạo vận đơn')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _field('Người gửi', _sender,
                validator: _required, icon: Icons.store_outlined),
            _field('Người nhận', _receiver,
                validator: _required, icon: Icons.person_outline),
            _field('SĐT người nhận', _phone,
                validator: _validatePhone,
                keyboard: TextInputType.phone,
                icon: Icons.phone_outlined),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _field('Nơi gửi', _origin, validator: _required),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child:
                      _field('Nơi nhận', _destination, validator: _required),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _field('Khối lượng (kg)', _weight,
                      validator: _validateWeight,
                      keyboard: const TextInputType.numberWithOptions(
                        decimal: true,
                      )),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _field('Thu hộ COD (đ)', _cod,
                      validator: _validateCod,
                      keyboard: TextInputType.number),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: DropdownButtonFormField<String?>(
                initialValue: _vehiclePlate,
                decoration: const InputDecoration(
                  labelText: 'Gán xe (không bắt buộc)',
                  prefixIcon: Icon(Icons.local_shipping_outlined),
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem(value: null, child: Text('Chưa gán')),
                  for (final v in vehicles)
                    DropdownMenuItem(
                      value: v.plate,
                      child: Text('${v.plate} · ${v.driverName}'),
                    ),
                ],
                onChanged: (v) => setState(() => _vehiclePlate = v),
              ),
            ),
            _field('Ghi chú', _note, maxLines: 3, icon: Icons.notes),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Lưu vận đơn'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
