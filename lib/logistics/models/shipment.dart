import 'package:flutter/material.dart';

enum ShipmentStatus {
  pending('Chờ lấy hàng', Icons.schedule, Color(0xFFE6A23C)),
  inTransit('Đang vận chuyển', Icons.local_shipping_outlined, Color(0xFF409EFF)),
  delivered('Đã giao', Icons.check_circle_outline, Color(0xFF2E9E5B)),
  cancelled('Đã hủy', Icons.cancel_outlined, Color(0xFFD9534F));

  const ShipmentStatus(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;
}

class Shipment {
  Shipment({
    required this.code,
    required this.senderName,
    required this.receiverName,
    required this.receiverPhone,
    required this.origin,
    required this.destination,
    required this.weightKg,
    required this.codAmount,
    required this.createdAt,
    this.status = ShipmentStatus.pending,
    this.vehiclePlate,
    this.note = '',
  });

  final String code;
  final String senderName;
  final String receiverName;
  final String receiverPhone;
  final String origin;
  final String destination;
  final double weightKg;

  /// Tiền thu hộ (VND), 0 nếu không thu hộ.
  final int codAmount;
  final DateTime createdAt;
  ShipmentStatus status;
  String? vehiclePlate;
  String note;
}
