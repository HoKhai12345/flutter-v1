import 'package:flutter/material.dart';

import '../data/logistics_store.dart';
import '../format.dart';
import '../models/shipment.dart';
import '../models/vehicle.dart';
import '../widgets/status_chip.dart';

class VehiclesScreen extends StatelessWidget {
  const VehiclesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = LogisticsScope.of(context);

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: store.vehicles.length,
      itemBuilder: (context, i) {
        final v = store.vehicles[i];
        final active = store.shipments
            .where((s) =>
                s.vehiclePlate == v.plate &&
                (s.status == ShipmentStatus.pending ||
                    s.status == ShipmentStatus.inTransit))
            .length;

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    color: Colors.white,
                    width: 88,
                    height: 64,
                    child: Image.asset(v.imageAsset, fit: BoxFit.contain),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        v.plate,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      Text(v.driverName),
                      const SizedBox(height: 2),
                      Text(
                        'Tải trọng ${formatWeight(v.capacityKg)} · $active đơn',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 6),
                      StatusChip.vehicle(v.status),
                    ],
                  ),
                ),
                PopupMenuButton<VehicleStatus>(
                  tooltip: 'Đổi trạng thái xe',
                  enabled: v.status != VehicleStatus.onTrip,
                  onSelected: (s) => store.setVehicleStatus(v, s),
                  itemBuilder: (_) => [
                    if (v.status != VehicleStatus.maintenance)
                      const PopupMenuItem(
                        value: VehicleStatus.maintenance,
                        child: Text('Chuyển sang bảo dưỡng'),
                      ),
                    if (v.status == VehicleStatus.maintenance)
                      const PopupMenuItem(
                        value: VehicleStatus.available,
                        child: Text('Đánh dấu sẵn sàng'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
