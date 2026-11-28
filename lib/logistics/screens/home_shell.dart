import 'package:flutter/material.dart';

import '../models/shipment.dart';
import 'dashboard_screen.dart';
import 'shipment_detail_screen.dart';
import 'shipment_form_screen.dart';
import 'shipments_screen.dart';
import 'vehicles_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.userEmail, required this.onLogout});

  final String userEmail;
  final VoidCallback onLogout;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  var _tab = 0;
  ShipmentStatus? _shipmentFilter;

  static const _titles = ['Tổng quan', 'Vận đơn', 'Đội xe'];

  void _openShipments(ShipmentStatus? filter) {
    setState(() {
      _shipmentFilter = filter;
      _tab = 1;
    });
  }

  Future<void> _createShipment() async {
    final created = await Navigator.of(context).push<Shipment>(
      MaterialPageRoute(builder: (_) => const ShipmentFormScreen()),
    );
    if (created == null || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Đã tạo vận đơn ${created.code}'),
        action: SnackBarAction(
          label: 'Xem',
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ShipmentDetailScreen(shipment: created),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _confirmLogout() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Đăng xuất?'),
        content: Text('Tài khoản: ${widget.userEmail}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Đăng xuất'),
          ),
        ],
      ),
    );
    if (ok == true) widget.onLogout();
  }

  @override
  Widget build(BuildContext context) {
    final body = switch (_tab) {
      0 => DashboardScreen(
          userEmail: widget.userEmail,
          onOpenShipments: _openShipments,
        ),
      1 => ShipmentsScreen(
          filter: _shipmentFilter,
          onFilterChanged: (f) => setState(() => _shipmentFilter = f),
        ),
      _ => const VehiclesScreen(),
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_tab]),
        actions: [
          IconButton(
            tooltip: 'Đăng xuất',
            icon: const Icon(Icons.logout),
            onPressed: _confirmLogout,
          ),
        ],
      ),
      body: body,
      floatingActionButton: _tab == 2
          ? null
          : FloatingActionButton.extended(
              onPressed: _createShipment,
              icon: const Icon(Icons.add),
              label: const Text('Tạo vận đơn'),
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Tổng quan',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            selectedIcon: Icon(Icons.inventory_2),
            label: 'Vận đơn',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_shipping_outlined),
            selectedIcon: Icon(Icons.local_shipping),
            label: 'Đội xe',
          ),
        ],
      ),
    );
  }
}
