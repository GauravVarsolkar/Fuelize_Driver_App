import 'package:intl/intl.dart';

class DashBoard {
  final dynamic availableQuantity;
  final String reportTime;
  final String distanceTravelled;
  final num deliveredQuantity;
  final int orderDelivered;
  final int orderPending;
  final String currency;

  DashBoard({
    required this.availableQuantity,
    required this.reportTime,
    required this.distanceTravelled,
    required this.deliveredQuantity,
    required this.orderDelivered,
    required this.orderPending,
    required this.currency

  });

  @override
  String toString() {
    return 'DashBoard{availableQuantity: $availableQuantity,reportTime: $reportTime,distanceTravelled: $distanceTravelled,deliveredQuantity: $deliveredQuantity,orderDelivered: $orderDelivered,orderPending: $orderPending,currency: $currency}';
  }

  factory DashBoard.fromMap(Map<String, dynamic> data) {
    return DashBoard(
        availableQuantity: data['available_quantity'] ?? '0',
        reportTime: (data['report_time'] ?? '').toString(),
        distanceTravelled: (data['distance_traveled'] ?? '').toString(),
        deliveredQuantity: _toNum(data['delivered_quantity']),
        orderDelivered: _toInt(data['orders_delivered']),
        orderPending: _toInt(data['orders_pending']),
        currency: (data['currency'] ?? '').toString()
    );
  }
}

num _toNum(dynamic value) {
  if (value == null) return 0;
  if (value is num) return value;
  return num.tryParse(value.toString().replaceAll(',', '')) ?? 0;
}

int _toInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value.toString().replaceAll(',', '')) ?? 0;
}
