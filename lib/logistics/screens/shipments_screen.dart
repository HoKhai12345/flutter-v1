import 'package:flutter/material.dart';

import '../data/logistics_store.dart';
import '../models/shipment.dart';
import '../widgets/shipment_tile.dart';
import 'shipment_detail_screen.dart';

class ShipmentsScreen extends StatefulWidget {
  const ShipmentsScreen({
    super.key,
    required this.filter,
    required this.onFilterChanged,
  });

  final ShipmentStatus? filter;
  final ValueChanged<ShipmentStatus?> onFilterChanged;

  @override
  State<ShipmentsScreen> createState() => _ShipmentsScreenState();
}

class _ShipmentsScreenState extends State<ShipmentsScreen> {
  var _query = '';

  bool _matches(Shipment s) {
    if (widget.filter != null && s.status != widget.filter) return false;
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return [
      s.code,
      s.receiverName,
      s.receiverPhone,
      s.senderName,
      s.destination,
    ].any((f) => f.toLowerCase().contains(q));
  }

  @override
  Widget build(BuildContext context) {
    final store = LogisticsScope.of(context);
    final items = store.shipments.where(_matches).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Tìm mã đơn, người nhận, SĐT, nơi đến...',
              prefixIcon: const Icon(Icons.search),
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: [
              _filterChip('Tất cả', null),
              for (final s in ShipmentStatus.values) _filterChip(s.label, s),
            ],
          ),
        ),
        Expanded(
          child: items.isEmpty
              ? const Center(child: Text('Không có vận đơn nào'))
              : ListView.builder(
                  padding: const EdgeInsets.only(bottom: 88),
                  itemCount: items.length,
                  itemBuilder: (context, i) => ShipmentTile(
                    shipment: items[i],
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            ShipmentDetailScreen(shipment: items[i]),
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _filterChip(String label, ShipmentStatus? status) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(
        label: Text(label),
        selected: widget.filter == status,
        onSelected: (_) => widget.onFilterChanged(status),
      ),
    );
  }
}
