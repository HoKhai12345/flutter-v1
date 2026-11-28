import 'package:flutter/material.dart';

import '../data/logistics_store.dart';
import '../format.dart';
import '../models/shipment.dart';
import '../models/vehicle.dart';
import '../widgets/status_chip.dart';

class ShipmentDetailScreen extends StatelessWidget {
  const ShipmentDetailScreen({super.key, required this.shipment});

  final Shipment shipment;

  Future<void> _changeStatus(
    BuildContext context,
    LogisticsStore store,
    ShipmentStatus status,
  ) async {
    if (status == ShipmentStatus.inTransit && shipment.vehiclePlate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cần gán xe trước khi vận chuyển')),
      );
      return;
    }
    if (status == ShipmentStatus.cancelled) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Hủy vận đơn?'),
          content: Text('Vận đơn ${shipment.code} sẽ bị hủy.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Không'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Hủy đơn'),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }
    store.updateStatus(shipment, status);
  }

  @override
  Widget build(BuildContext context) {
    final store = LogisticsScope.of(context);
    final theme = Theme.of(context);
    final status = shipment.status;
    final editable = status == ShipmentStatus.pending;

    // Xe có thể chọn: xe đang gán + xe không bảo dưỡng.
    final selectable = store.vehicles
        .where((v) =>
            v.plate == shipment.vehiclePlate ||
            v.status != VehicleStatus.maintenance)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text('Vận đơn ${shipment.code}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              StatusChip.shipment(status),
              const Spacer(),
              Text(
                formatDateTime(shipment.createdAt),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 12),
          _Section(
            title: 'Tuyến đường',
            rows: [
              ('Nơi gửi', shipment.origin),
              ('Nơi nhận', shipment.destination),
            ],
          ),
          _Section(
            title: 'Người gửi / nhận',
            rows: [
              ('Người gửi', shipment.senderName),
              ('Người nhận', shipment.receiverName),
              ('SĐT nhận', shipment.receiverPhone),
            ],
          ),
          _Section(
            title: 'Hàng hóa',
            rows: [
              ('Khối lượng', formatWeight(shipment.weightKg)),
              (
                'Thu hộ (COD)',
                shipment.codAmount > 0 ? formatVnd(shipment.codAmount) : 'Không'
              ),
              if (shipment.note.isNotEmpty) ('Ghi chú', shipment.note),
            ],
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Xe vận chuyển', style: theme.textTheme.titleSmall),
                  const SizedBox(height: 8),
                  if (editable)
                    DropdownButtonFormField<String?>(
                      initialValue: shipment.vehiclePlate,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      items: [
                        const DropdownMenuItem(
                          value: null,
                          child: Text('Chưa gán xe'),
                        ),
                        for (final v in selectable)
                          DropdownMenuItem(
                            value: v.plate,
                            child: Text('${v.plate} · ${v.driverName}'),
                          ),
                      ],
                      onChanged: (plate) => store.assignVehicle(shipment, plate),
                    )
                  else
                    Text(_vehicleText(store)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ..._actions(context, store),
        ],
      ),
    );
  }

  String _vehicleText(LogisticsStore store) {
    final v = store.vehicleByPlate(shipment.vehiclePlate);
    return v == null ? 'Chưa gán xe' : '${v.plate} · ${v.driverName}';
  }

  List<Widget> _actions(BuildContext context, LogisticsStore store) {
    Widget primary(String label, IconData icon, ShipmentStatus to) =>
        FilledButton.icon(
          onPressed: () => _changeStatus(context, store, to),
          icon: Icon(icon),
          label: Text(label),
        );
    final cancel = OutlinedButton.icon(
      onPressed: () =>
          _changeStatus(context, store, ShipmentStatus.cancelled),
      icon: const Icon(Icons.cancel_outlined),
      label: const Text('Hủy đơn'),
      style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
    );

    return switch (shipment.status) {
      ShipmentStatus.pending => [
          primary('Bắt đầu vận chuyển', Icons.local_shipping,
              ShipmentStatus.inTransit),
          const SizedBox(height: 8),
          cancel,
        ],
      ShipmentStatus.inTransit => [
          primary('Xác nhận đã giao', Icons.check_circle,
              ShipmentStatus.delivered),
          const SizedBox(height: 8),
          cancel,
        ],
      _ => [],
    };
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.rows});

  final String title;
  final List<(String, String)> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleSmall),
            const SizedBox(height: 6),
            for (final (label, value) in rows)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 110,
                      child: Text(
                        label,
                        style: TextStyle(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    Expanded(child: Text(value)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
