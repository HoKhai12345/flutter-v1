import 'package:flutter/material.dart';

import '../data/logistics_store.dart';
import '../format.dart';
import '../models/shipment.dart';
import '../models/vehicle.dart';
import '../widgets/shipment_tile.dart';
import 'shipment_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.userEmail,
    required this.onOpenShipments,
  });

  final String userEmail;

  /// Mở tab Vận đơn, lọc sẵn theo trạng thái (null = tất cả).
  final void Function(ShipmentStatus? filter) onOpenShipments;

  @override
  Widget build(BuildContext context) {
    final store = LogisticsScope.of(context);
    final theme = Theme.of(context);
    final recent = store.shipments.take(3).toList();
    final available = store.vehicles
        .where((v) => v.status == VehicleStatus.available)
        .length;

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            'Xin chào, $userEmail',
            style: theme.textTheme.titleMedium,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.7,
            children: [
              for (final status in ShipmentStatus.values)
                _StatCard(
                  label: status.label,
                  value: store.countByStatus(status).toString(),
                  icon: status.icon,
                  color: status.color,
                  onTap: () => onOpenShipments(status),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: _InfoCard(
                  icon: Icons.payments_outlined,
                  title: 'COD chưa thu',
                  value: formatVnd(store.totalCodPending),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _InfoCard(
                  icon: Icons.local_shipping_outlined,
                  title: 'Xe sẵn sàng',
                  value: '$available / ${store.vehicles.length}',
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 8, 4),
          child: Row(
            children: [
              Text('Vận đơn gần đây', style: theme.textTheme.titleMedium),
              const Spacer(),
              TextButton(
                onPressed: () => onOpenShipments(null),
                child: const Text('Xem tất cả'),
              ),
            ],
          ),
        ),
        for (final s in recent)
          ShipmentTile(
            shipment: s,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ShipmentDetailScreen(shipment: s),
              ),
            ),
          ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, color: color, size: 20),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(label, overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: scheme.onPrimaryContainer),
          const SizedBox(height: 8),
          Text(title, style: TextStyle(color: scheme.onPrimaryContainer)),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: scheme.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
