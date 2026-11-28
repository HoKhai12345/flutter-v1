import 'package:flutter/material.dart';

import '../models/shipment.dart';
import '../models/vehicle.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  factory StatusChip.shipment(ShipmentStatus status) => StatusChip(
        label: status.label,
        color: status.color,
        icon: status.icon,
      );

  factory StatusChip.vehicle(VehicleStatus status) => StatusChip(
        label: status.label,
        color: switch (status) {
          VehicleStatus.available => const Color(0xFF2E9E5B),
          VehicleStatus.onTrip => const Color(0xFF409EFF),
          VehicleStatus.maintenance => const Color(0xFF909399),
        },
      );

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
