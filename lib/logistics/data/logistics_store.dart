import 'package:flutter/widgets.dart';

import '../models/shipment.dart';
import '../models/vehicle.dart';

/// Kho dữ liệu trong bộ nhớ (mock). Thay bằng API/DB khi có backend.
class LogisticsStore extends ChangeNotifier {
  LogisticsStore({List<Shipment>? shipments, List<Vehicle>? vehicles})
      : _shipments = shipments ?? _seedShipments(),
        _vehicles = vehicles ?? _seedVehicles();

  final List<Shipment> _shipments;
  final List<Vehicle> _vehicles;

  List<Shipment> get shipments => List.unmodifiable(
        [..._shipments]..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
      );

  List<Vehicle> get vehicles => List.unmodifiable(_vehicles);

  int countByStatus(ShipmentStatus status) =>
      _shipments.where((s) => s.status == status).length;

  int get totalCodPending => _shipments
      .where((s) =>
          s.status == ShipmentStatus.pending ||
          s.status == ShipmentStatus.inTransit)
      .fold(0, (sum, s) => sum + s.codAmount);

  Vehicle? vehicleByPlate(String? plate) {
    for (final v in _vehicles) {
      if (v.plate == plate) return v;
    }
    return null;
  }

  String nextCode() {
    var max = 0;
    for (final s in _shipments) {
      final n = int.tryParse(s.code.replaceAll(RegExp(r'\D'), '')) ?? 0;
      if (n > max) max = n;
    }
    return 'VD${(max + 1).toString().padLeft(5, '0')}';
  }

  void addShipment(Shipment shipment) {
    _shipments.add(shipment);
    _syncVehicleStatus();
    notifyListeners();
  }

  void updateStatus(Shipment shipment, ShipmentStatus status) {
    shipment.status = status;
    _syncVehicleStatus();
    notifyListeners();
  }

  void assignVehicle(Shipment shipment, String? plate) {
    shipment.vehiclePlate = plate;
    _syncVehicleStatus();
    notifyListeners();
  }

  void setVehicleStatus(Vehicle vehicle, VehicleStatus status) {
    vehicle.status = status;
    notifyListeners();
  }

  /// Xe có đơn đang vận chuyển => "Đang chạy"; hết đơn => "Sẵn sàng".
  /// Xe đang bảo dưỡng giữ nguyên.
  void _syncVehicleStatus() {
    for (final v in _vehicles) {
      if (v.status == VehicleStatus.maintenance) continue;
      final busy = _shipments.any((s) =>
          s.vehiclePlate == v.plate && s.status == ShipmentStatus.inTransit);
      v.status = busy ? VehicleStatus.onTrip : VehicleStatus.available;
    }
  }

  static List<Vehicle> _seedVehicles() => [
        Vehicle(
          plate: '29C-123.45',
          driverName: 'Nguyễn Văn An',
          capacityKg: 1500,
          imageAsset: 'assets/images/icon-xe-1.png',
          status: VehicleStatus.onTrip,
        ),
        Vehicle(
          plate: '30H-678.90',
          driverName: 'Trần Minh Đức',
          capacityKg: 2500,
          imageAsset: 'assets/images/icon-xe-2.png',
        ),
        Vehicle(
          plate: '51D-246.80',
          driverName: 'Lê Hoàng Nam',
          capacityKg: 1000,
          imageAsset: 'assets/images/icon-xe-3.png',
          status: VehicleStatus.maintenance,
        ),
      ];

  static List<Shipment> _seedShipments() {
    final now = DateTime.now();
    return [
      Shipment(
        code: 'VD00001',
        senderName: 'Shop Hoa Mai',
        receiverName: 'Phạm Thu Hà',
        receiverPhone: '0912345678',
        origin: 'Hà Nội',
        destination: 'Hải Phòng',
        weightKg: 12.5,
        codAmount: 450000,
        createdAt: now.subtract(const Duration(days: 2, hours: 3)),
        status: ShipmentStatus.delivered,
        vehiclePlate: '29C-123.45',
      ),
      Shipment(
        code: 'VD00002',
        senderName: 'Công ty Minh Phát',
        receiverName: 'Đỗ Quang Huy',
        receiverPhone: '0987654321',
        origin: 'Hà Nội',
        destination: 'Nam Định',
        weightKg: 80,
        codAmount: 0,
        createdAt: now.subtract(const Duration(days: 1, hours: 5)),
        status: ShipmentStatus.inTransit,
        vehiclePlate: '29C-123.45',
      ),
      Shipment(
        code: 'VD00003',
        senderName: 'Shop Hoa Mai',
        receiverName: 'Vũ Thị Lan',
        receiverPhone: '0901122334',
        origin: 'Hà Nội',
        destination: 'Bắc Ninh',
        weightKg: 3.2,
        codAmount: 1200000,
        createdAt: now.subtract(const Duration(hours: 6)),
      ),
      Shipment(
        code: 'VD00004',
        senderName: 'Kho Đông Anh',
        receiverName: 'Hoàng Văn Tùng',
        receiverPhone: '0933445566',
        origin: 'Hà Nội',
        destination: 'Thái Nguyên',
        weightKg: 250,
        codAmount: 0,
        createdAt: now.subtract(const Duration(hours: 2)),
      ),
      Shipment(
        code: 'VD00005',
        senderName: 'Công ty Minh Phát',
        receiverName: 'Ngô Bảo Châu',
        receiverPhone: '0977889900',
        origin: 'Hà Nội',
        destination: 'Hưng Yên',
        weightKg: 18,
        codAmount: 300000,
        createdAt: now.subtract(const Duration(days: 3)),
        status: ShipmentStatus.cancelled,
        note: 'Khách hủy đơn',
      ),
    ];
  }
}

/// Cung cấp [LogisticsStore] xuống cây widget và rebuild khi dữ liệu đổi.
class LogisticsScope extends InheritedNotifier<LogisticsStore> {
  const LogisticsScope({
    super.key,
    required LogisticsStore store,
    required super.child,
  }) : super(notifier: store);

  static LogisticsStore of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LogisticsScope>();
    assert(scope != null, 'Không tìm thấy LogisticsScope');
    return scope!.notifier!;
  }
}
