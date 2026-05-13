import 'package:atd/features/routine_feature/data/models/plan_details.dart';
import 'package:atd/features/routine_feature/data/models/product_details.dart';
import 'package:atd/features/routine_feature/data/models/routine.dart';
import 'package:atd/features/routine_feature/data/models/vehicle_details.dart';
import '../../../vehicle_readings_feature/data/models/vehicle_details.dart';
import 'dashboard.dart';

class RoutineDetails {
  VehicleDetails vehicleDetails;
  DashBoard dashBoard;
  ProductDetails productDetails;
  PlanDetails planDetails;
  List<Routine> routineList;

  RoutineDetails({
    required this.vehicleDetails,
    required this.productDetails,
    required this.planDetails,
    required this.routineList,
    required this.dashBoard
  });

  @override
  String toString() {
    return 'RoutineDetails{vehicleDetails: $vehicleDetails, productDetails: $productDetails,dashBoard: $dashBoard, planDetails: $planDetails, routineList: $routineList}';
  }

  factory RoutineDetails.fromMap(Map<String, dynamic> data) {
    return RoutineDetails(
      vehicleDetails: VehicleDetails.fromMap(
          Map<String, dynamic>.from(data['vehicle'] ?? <String, dynamic>{})),
      productDetails: ProductDetails.fromMap(
          Map<String, dynamic>.from(data['product'] ?? <String, dynamic>{})),
      planDetails: PlanDetails.fromMap(
          Map<String, dynamic>.from(data['plan'] ?? <String, dynamic>{})),
      dashBoard: DashBoard.fromMap(
          Map<String, dynamic>.from(data['dashboard'] ?? <String, dynamic>{})),
      routineList: _parseRoutines(data['routines']),
    );
  }
}

List<Routine> _parseRoutines(dynamic raw) {
  if (raw == null) return [];
  final List<Routine> list = [];
  for (final item in List.from(raw)) {
    try {
      list.add(Routine.fromMap(Map<String, dynamic>.from(item)));
    } catch (e, st) {
      // Skip malformed entries instead of dropping the whole dashboard.
      print('Routine.fromMap skipped a bad entry: $e\n$st\nentry=$item');
    }
  }
  return list;
}
