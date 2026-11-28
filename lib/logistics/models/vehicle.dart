enum VehicleStatus {
  available('Sẵn sàng'),
  onTrip('Đang chạy'),
  maintenance('Bảo dưỡng');

  const VehicleStatus(this.label);

  final String label;
}

class Vehicle {
  Vehicle({
    required this.plate,
    required this.driverName,
    required this.capacityKg,
    required this.imageAsset,
    this.status = VehicleStatus.available,
  });

  final String plate;
  final String driverName;
  final double capacityKg;
  final String imageAsset;
  VehicleStatus status;
}
