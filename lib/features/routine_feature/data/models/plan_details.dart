import 'package:intl/intl.dart';

class PlanDetails {
  final int id;
  final int catId;
  final int shift;
  final int totalOrders;
  final double totalQuantity;
  final String category;
  final DateTime startDateTime;

  PlanDetails({
    required this.id,
    required this.shift,
    required this.totalOrders,
    required this.totalQuantity,
    required this.startDateTime,
    required this.category,
    required this.catId
  });

  @override
  String toString() {
    return 'PlanDetails{id: $id, shift: $shift, totalOrders: $totalOrders, totalQuantity: $totalQuantity, startDateTime: $startDateTime,category: $category}';
  }

  factory PlanDetails.fromMap(Map<String, dynamic> data) {
    return PlanDetails(
      id: _toInt(data['id']),
      catId: _toInt(data['catId']),
      shift: _toInt(data['shift']),
      totalOrders: _toInt(data['total_order']),
      totalQuantity: _toDouble(data['total_quantity']),
      category: (data['category'] ?? '').toString(),
      startDateTime: _parseDate(data['report_time']),
    );
  }
}

double _toDouble(dynamic value) {
  if (value == null) return 0;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString().replaceAll(',', '')) ?? 0;
}

int _toInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value.toString().replaceAll(',', '')) ?? 0;
}

DateTime _parseDate(dynamic value) {
  if (value == null) return DateTime.now();
  final str = value.toString();
  // Backend sends 24-hour clock; try strict 24-hour first, then fall back.
  for (final pattern in const [
    'yyyy-MM-dd HH:mm:ss',
    'yyyy-MM-dd hh:mm:ss',
    'yyyy-MM-ddTHH:mm:ss',
  ]) {
    try {
      return DateFormat(pattern).parse(str);
    } catch (_) {}
  }
  return DateTime.tryParse(str) ?? DateTime.now();
}
