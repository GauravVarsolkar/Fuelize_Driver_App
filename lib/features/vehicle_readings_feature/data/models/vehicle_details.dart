import 'package:atd/features/vehicle_readings_feature/data/models/image_details.dart';

class VehicleReadings {
  double? remoteOdometer;
  double? odometer;
  double? remoteTotalizeDuLeft;
  double? totalizeDuLeft;
  double? remoteTotalizeDuRight;
  double? totalizeDuRight;
  DateTime? remoteDateTime;
  DateTime? dateTime;
  double? remoteFuelLevel;
  double? fuelLevel;
  List<ImageDetails> imageDetailsList = [];

  VehicleReadings({
    this.remoteOdometer,
    this.odometer,
    this.remoteTotalizeDuLeft,
    this.totalizeDuLeft,
    this.remoteTotalizeDuRight,
    this.totalizeDuRight,
    this.remoteDateTime,
    this.dateTime,
    this.remoteFuelLevel,
    this.fuelLevel,
  });

  @override
  toString() {
    return 'VehicleReadings{ remoteOdometer : $remoteOdometer, remoteTotalizeDuLeft : $remoteTotalizeDuLeft, remoteTotalizeDuRight : $remoteTotalizeDuRight, remoteFuelLevel : $remoteFuelLevel }';
  }

  Map<String, dynamic> toMap() {
    return {
      'odometer': odometer,
      'totalizer_du1': totalizeDuLeft,
      // 'totalizer_du2': totalizeDuRight,
      // 'image': imageDetailsList.map((e) => e.imageId).toList()
    };
  }

  factory VehicleReadings.fromMap(Map<String, dynamic> value) {
    return VehicleReadings(
      remoteOdometer: double.tryParse(value['odometer'].toString()),
      remoteTotalizeDuLeft: double.tryParse(value['totalizer_du1'].toString()),
      remoteTotalizeDuRight: double.tryParse(value['totalizer_du2'].toString()),
      remoteFuelLevel: double.tryParse(value['fuel_level'].toString()),
    );
  }
}
