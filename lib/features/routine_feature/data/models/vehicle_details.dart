class VehicleDetails {
  final int id;
  final String vehicleRegNo;
  final String make;
  final String model;
  final double tankCapacity;
  final double availableQuantity;

  VehicleDetails({
    required this.id,
    required this.vehicleRegNo,
    required this.make,
    required this.model,
    required this.tankCapacity,
    required this.availableQuantity,
  });

  @override
  String toString() {
    return 'VehicleDetails{id: $id, vehicleRegNo: $vehicleRegNo, make: $make, model: $model, tankCapacity: $tankCapacity, availableQuantity: $availableQuantity}';
  }

  factory VehicleDetails.fromMap(Map<String, dynamic> data) {
    return VehicleDetails(
      id: _toInt(data['id']),
      vehicleRegNo: (data['reg_number'] ?? '').toString(),
      make: (data['make'] ?? '').toString(),
      model: (data['model'] ?? '').toString(),
      tankCapacity: _toDouble(data['tank_capacity']),
      availableQuantity: _toDouble(data['available_quantity']),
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
