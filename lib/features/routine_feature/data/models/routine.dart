import 'dart:ui';
import 'package:atd/features/routine_feature/data/models/additonal_charge.dart';
import 'package:atd/features/routine_feature/data/models/products.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import '../../../../models/return_quantity_model.dart';
import '../../../non_diseal_delivery/lpg_return_and_deliver_screen.dart';
import '../../../vehicle_readings_feature/data/models/image_details.dart';
import '../../display/pages/delivery/delivery_invoice_screen.dart';
import 'asset.dart';
import 'bill.dart';
import 'cylinder_products.dart';

part 'routine.g.dart';

@HiveType(typeId: 4)
class Routine {
  @HiveField(1)
  int id;
  @HiveField(2)
  String type;
  @HiveField(3)
  String name;
  @HiveField(4)
  String pocName;
  @HiveField(5)
  String? pocMobile;
  @HiveField(6)
  String address;
  @HiveField(7)
  double? distance;
  @HiveField(8)
  double latitude;
  @HiveField(9)
  double longitude;
  @HiveField(10)
  String status;
  @HiveField(11)
  int statusCode;
  @HiveField(12)
  int? serviceTime;
  @HiveField(13)
  double? quantity;
  @HiveField(14)
  String? paymentMode;
  @HiveField(15)
  String? date;
  @HiveField(16)
  num? pricePerLitre;
  @HiveField(17)
  double? price;
  @HiveField(18)
  double endQuantity = 0;
  @HiveField(19)
  double? odometerReading;
  @HiveField(20)
  List<Asset>? assetList;
  @HiveField(21)
  List<Asset> assetsReport = [];
  @HiveField(22)
  List<Bill> bills = [];
  @HiveField(23)
  DateTime? arrivedDatetime;
  @HiveField(24)
  DateTime? endDateTime;
  @HiveField(25)
  List<Bill> refillReportList = [];
  @HiveField(26)
  String? recieverName;
  @HiveField(27)
  double? endLatitude;
  @HiveField(28)
  double? endLongitude;
  @HiveField(29)
  Image? receiverSignatureImage;
  @HiveField(30)
  double? startTotalizerDuLeft;
  @HiveField(31)
  double? startTotalizerDuRight;
  @HiveField(32)
  double? endTotalizerDuLeft;
  @HiveField(33)
  double? endTotalizerDuRight;
  List<ImageDetails> imageList = [];
  @HiveField(35)
  List<AdditionCharge>? additionalChargesList = [];
  @HiveField(36)
  double? endPrice;
  @HiveField(37)
  dynamic otp;
  @HiveField(38)
  int? orderId;
  @HiveField(39)
  int? categoryId;
  @HiveField(40)
  int? dispensedQuantity;
  @HiveField(41)
  int? receivedQuantity;
  @HiveField(42)
  bool? securityDeposit;
  @HiveField(43)
  List<Products>? products;
  @HiveField(44)
  int? productQuantities;
  @HiveField(45)
  bool? paymentCollected;
  @HiveField(46)
  int? totalProductQuantities;
  @HiveField(47)
  Asset? deliveredQuantities;
  @HiveField(48)
  List<ReturnQuantityModel>? returnQuantityModel = [];
  @HiveField(49)
  List<CylinderProducts>? cylinderProducts;
  @HiveField(59)
  int? managerSignatureId;
  @HiveField(60)
  String? poNumber;
  @HiveField(61)
  String? dnNumber;

  Routine(
      {required this.id,
      required this.type,
      required this.name,
      required this.pocName,
      required this.address,
      required this.latitude,
      required this.longitude,
      required this.status,
      required this.statusCode,
       this.poNumber,
       this.dnNumber,
      this.pocMobile,
      this.distance,
      this.serviceTime,
      this.quantity,
      this.date,
      this.pricePerLitre,
      this.price,
      this.assetList,
      this.paymentMode,
      this.odometerReading,
      this.arrivedDatetime,
      this.endDateTime,
      this.recieverName,
      this.orderId,
      this.otp,
      this.categoryId,
      this.dispensedQuantity,
      this.receivedQuantity,
      this.securityDeposit,
      this.products,
      this.productQuantities,
      this.paymentCollected,
      this.totalProductQuantities,
      this.deliveredQuantities,
      this.cylinderProducts,
      this.managerSignatureId});

  @override
  String toString() {
    return 'Routine{id: $id, type: $type, name: $name, pocName: $pocName, pocMobile: $pocMobile, address: $address, distance: $distance, latitude: $latitude, longitude: $longitude, status: $status, statusCode: $statusCode,poNumber:$poNumber,dnNumber:$dnNumber, serviceTime: $serviceTime, quantity: $quantity, paymentMode: $paymentMode, date: $date, pricePerLitre: $pricePerLitre, price: $price, endQuantity: $endQuantity, odometerReading: $odometerReading, assetList: $assetList, assetsReport: $assetsReport, bills: $bills, arrivedDatetime: $arrivedDatetime, endDateTime: $endDateTime, refillReportList: $refillReportList, recieverName: $recieverName, endLatitude: $endLatitude, endLongitude: $endLongitude, receiverSignatureImage: $receiverSignatureImage, startTotalizerDuLeft: $startTotalizerDuLeft, startTotalizerDuRight: $startTotalizerDuRight, endTotalizerDuLeft: $endTotalizerDuLeft, endTotalizerDuRight: $endTotalizerDuRight, receiptImage: $imageList, additionalChargesList: $additionalChargesList, endPrice: $endPrice,orderId: $orderId,otp: $otp,categoryId: $categoryId,dispensedQuantity: $dispensedQuantity,receivedQuantity: $receivedQuantity,securityDeposit: $securityDeposit,products: $products,productQuantities: $productQuantities,totalProductQuantities: $totalProductQuantities,paymentCollected: $paymentCollected,asset: $deliveredQuantities,returnQuantityModel: $returnQuantityModel,cylinderProducts: $cylinderProducts,managerSignatureId: $managerSignatureId}';
  }

  factory Routine.fromMap(Map<String, dynamic> value) {
    return Routine(
        id: _routineToInt(value['routine_id']),
        type: (value['type'] ?? '').toString(),
        name: (value['name'] ?? '').toString(),
        pocName: (value['poc_name'] ?? '').toString(),
        address: (value['address'] ?? '').toString(),
        latitude: _routineToDouble(value['latitude']),
        longitude: _routineToDouble(value['longitude']),
        status: (value['status'] ?? '').toString(),
        statusCode: _routineToInt(value['status_code']),
        orderId: value['order_id'] == null ? null : _routineToInt(value['order_id']),
        otp: value['otp'],
        pocMobile: value['poc_mobile']?.toString(),
        distance: _routineToNullableDouble(value['distance']),
        serviceTime: value['service_time'] == null
            ? null
            : _routineToInt(value['service_time']),
        quantity: _routineToNullableDouble(value['quantity']),
        paymentMode: value['payment_mode']?.toString(),
        date: value['order_date']?.toString(),
        pricePerLitre: value['product_rate'] is num
            ? value['product_rate'] as num
            : (value['product_rate'] != null
                ? num.tryParse(value['product_rate'].toString())
                : null),
        price: _routineToNullableDouble(value['total_bill']),
        products: List<Map<String, dynamic>>.from(value['products'] ?? [])
            .map((e) => Products.fromMap(e))
            .toList(),
        cylinderProducts:
            List<Map<String, dynamic>>.from(value['cylinder_products'] ?? [])
                .map((e) => CylinderProducts.fromMap(e))
                .toList(),
        productQuantities: value['product_quantities'] == null
            ? null
            : _routineToInt(value['product_quantities']),
        totalProductQuantities: value['total_product_quantities'] == null
            ? null
            : _routineToInt(value['total_product_quantities']),
        assetList: List<Map<String, dynamic>>.from(value['assets'] ?? [])
            .map((e) => Asset.fromMap(e))
            .toList());
  }

  Map<String, dynamic> toStartTripMap() {
    return {
      'routine_id': id,
      'odometer': odometerReading,
      'category_id': catId.value
    };
  }

  Map<String, dynamic> toEndTripMap() {
    return {
      'routine_id': id,
      'odometer': odometerReading,
      'du_left': endTotalizerDuLeft,
      // 'du_right': endTotalizerDuRight,
      'latitude': endLatitude,
      'longitude': endLongitude,
      'end_date_time': endDateTime != null
          ? DateFormat('yyyy-MM-dd hh:mm:ss').format(endDateTime!)
          : '',
      'image': imageList.map((e) => e.imageId).toList(),
    };
  }

  Map<String, dynamic> toRefillMap() {
    return {
      'routine_id': id,
      'odometer': odometerReading,
      'refill_list': bills.map((e) => e.toMap()).toList(),
      'latitude': endLatitude,
      'longitude': endLongitude,
      'arrived_date_time': arrivedDatetime != null
          ? DateFormat('yyyy-MM-dd hh:mm:ss').format(arrivedDatetime!)
          : '',
      'end_date_time': endDateTime != null
          ? DateFormat('yyyy-MM-dd hh:mm:ss').format(endDateTime!)
          : '',
      'service_time': serviceTime,
      'category_id': catId.value
    };
  }

  Map<String, dynamic> toDeliveryMap() {
    return {
      'routine_id': id,
        'po_number': poNumber ?? "",
    'dn_number': dnNumber ?? "",
      'odometer': odometerReading,
      'start_du_left': endTotalizerDuRight,
      // 'start_du_right': startTotalizerDuRight,
      'end_du_left': endTotalizerDuLeft,
      // 'end_du_right': endTotalizerDuRight,
      'dispensed_list': assetsReport
          .map((e) => e.toMap())
          .toList(), //TODO should uncomment the code based on requirement
      'dispensed_list': catId.value == 1
          ? [
              {
                "id": null,
                "name": "OtherAsset",
                "product_id": 1,
                "quantity": endQuantity,
                "odometer": null,
                "image": []
              }
            ]
          : [],
      'latitude': endLatitude,
      'longitude': endLongitude,
      'arrived_date_time': arrivedDatetime != null
          ? DateFormat('yyyy-MM-dd hh:mm:ss').format(arrivedDatetime!)
          : '',
      'end_date_time': endDateTime != null
          ? DateFormat('yyyy-MM-dd hh:mm:ss').format(endDateTime!)
          : '',
      'service_time': serviceTime,
      'receipt_image': imageList.map((e) => e.imageId).toList(),
      'payment_collected': paymentCollectValue.value,
      'category_id': catId.value,
      'dispensed_quantity': dispensedQuantityValue.value,
      'received_quantity': dispensedQuantityValue.value,
      'security_deposit': securityDepositValue.value,
      'return_quantities': returnQuantityModel?.map((e) => e.toMap()).toList(),
      'additional_charges':
          additionalChargesList?.map((e) => e.toMap()).toList(),
      // 'products': quantitiesNotifier
      'manager_sign_image': managerSignatureId,
      'receiver_signature_name': recieverName
    };
  }

  Map<String, dynamic> toBillMap() {
    return {
      'routine_id': id,
      'quantity': catId.value == 1 ? endQuantity : routineQuantity.value,
      'category_id': catId.value,
    };
  }
}

int _routineToInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value.toString().replaceAll(',', '')) ?? 0;
}

double _routineToDouble(dynamic value) {
  if (value == null) return 0;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString().replaceAll(',', '')) ?? 0;
}

double? _routineToNullableDouble(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString().replaceAll(',', ''));
}
