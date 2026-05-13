// To parse this JSON data, do
//
//     final newapiImplementation = newapiImplementationFromJson(jsonString);

import 'dart:convert';

NewapiImplementation newapiImplementationFromJson(String str) => NewapiImplementation.fromJson(json.decode(str));

String newapiImplementationToJson(NewapiImplementation data) => json.encode(data.toJson());

class NewapiImplementation {
  Result? result;

  NewapiImplementation({
    this.result,
  });

  factory NewapiImplementation.fromJson(Map<String, dynamic> json) => NewapiImplementation(
    result: json["result"] == null ? null : Result.fromJson(json["result"]),
  );

  Map<String, dynamic> toJson() => {
    "result": result?.toJson(),
  };
}

class Result {
  Dashboard? dashboard;
  Vehicle? vehicle;
  ResultProduct? product;
  Plan? plan;
  List<Routine>? routines;

  Result({
    this.dashboard,
    this.vehicle,
    this.product,
    this.plan,
    this.routines,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    dashboard: json["dashboard"] == null ? null : Dashboard.fromJson(json["dashboard"]),
    vehicle: json["vehicle"] == null ? null : Vehicle.fromJson(json["vehicle"]),
    product: json["product"] == null ? null : ResultProduct.fromJson(json["product"]),
    plan: json["plan"] == null ? null : Plan.fromJson(json["plan"]),
    routines: json["routines"] == null ? [] : List<Routine>.from(json["routines"]!.map((x) => Routine.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "dashboard": dashboard?.toJson(),
    "vehicle": vehicle?.toJson(),
    "product": product?.toJson(),
    "plan": plan?.toJson(),
    "routines": routines == null ? [] : List<dynamic>.from(routines!.map((x) => x.toJson())),
  };
}

class Dashboard {
  int? availableQuantity;
  String? reportTime;
  String? distanceTraveled;
  int? deliveredQuantity;
  int? ordersDelivered;
  int? ordersPending;

  Dashboard({
    this.availableQuantity,
    this.reportTime,
    this.distanceTraveled,
    this.deliveredQuantity,
    this.ordersDelivered,
    this.ordersPending,
  });

  factory Dashboard.fromJson(Map<String, dynamic> json) => Dashboard(
    availableQuantity: json["available_quantity"],
    reportTime: json["report_time"],
    distanceTraveled: json["distance_traveled"],
    deliveredQuantity: json["delivered_quantity"],
    ordersDelivered: json["orders_delivered"],
    ordersPending: json["orders_pending"],
  );

  Map<String, dynamic> toJson() => {
    "available_quantity": availableQuantity,
    "report_time": reportTime,
    "distance_traveled": distanceTraveled,
    "delivered_quantity": deliveredQuantity,
    "orders_delivered": ordersDelivered,
    "orders_pending": ordersPending,
  };
}

class Plan {
  int? id;
  String? category;
  int? catId;
  String? shift;
  int? totalOrder;
  int? totalQuantity;
  String? date;
  DateTime? reportTime;

  Plan({
    this.id,
    this.category,
    this.catId,
    this.shift,
    this.totalOrder,
    this.totalQuantity,
    this.date,
    this.reportTime,
  });

  factory Plan.fromJson(Map<String, dynamic> json) => Plan(
    id: json["id"],
    category: json["category"],
    catId: json["catId"],
    shift: json["shift"],
    totalOrder: json["total_order"],
    totalQuantity: json["total_quantity"],
    date: json["date"],
    reportTime: json["report_time"] == null ? null : DateTime.parse(json["report_time"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "category": category,
    "catId": catId,
    "shift": shift,
    "total_order": totalOrder,
    "total_quantity": totalQuantity,
    "date": date,
    "report_time": reportTime?.toIso8601String(),
  };
}

class ResultProduct {
  int? id;
  int? catId;
  String? name;
  String? skuUom;
  String? skuQty;

  ResultProduct({
    this.id,
    this.catId,
    this.name,
    this.skuUom,
    this.skuQty,
  });

  factory ResultProduct.fromJson(Map<String, dynamic> json) => ResultProduct(
    id: json["id"],
    catId: json["catId"],
    name: json["name"],
    skuUom: json["sku_uom"],
    skuQty: json["sku_qty"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "catId": catId,
    "name": name,
    "sku_uom": skuUom,
    "sku_qty": skuQty,
  };
}

class Routine {
  int? routineId;
  String? type;
  int? orderId;
  dynamic otp;
  String? name;
  String? routineTime;
  String? deliveryTime;
  String? pocName;
  String? pocMobile;
  String? address;
  dynamic distance;
  double? latitude;
  double? longitude;
  String? status;
  int? statusCode;
  int? serviceTime;
  String? quantity;
  String? paymentMode;
  List<ProductElement>? products;
  int? totalProductQuantities;
  int? productQuantities;
  List<dynamic>? assets;
  String? orderDate;
  double? productRate;
  double? totalBill;
  bool? collectPayment;

  Routine({
    this.routineId,
    this.type,
    this.orderId,
    this.otp,
    this.name,
    this.routineTime,
    this.deliveryTime,
    this.pocName,
    this.pocMobile,
    this.address,
    this.distance,
    this.latitude,
    this.longitude,
    this.status,
    this.statusCode,
    this.serviceTime,
    this.quantity,
    this.paymentMode,
    this.products,
    this.totalProductQuantities,
    this.productQuantities,
    this.assets,
    this.orderDate,
    this.productRate,
    this.totalBill,
    this.collectPayment,
  });

  factory Routine.fromJson(Map<String, dynamic> json) => Routine(
    routineId: json["routine_id"],
    type: json["type"],
    orderId: json["order_id"],
    otp: json["otp"],
    name: json["name"],
    routineTime: json["routine_time"],
    deliveryTime: json["delivery_time"],
    pocName: json["poc_name"],
    pocMobile: json["poc_mobile"],
    address: json["address"],
    distance: json["distance"],
    latitude: json["latitude"]?.toDouble(),
    longitude: json["longitude"]?.toDouble(),
    status: json["status"],
    statusCode: json["status_code"],
    serviceTime: json["service_time"],
    quantity: json["quantity"],
    paymentMode: json["payment_mode"],
    products: json["products"] == null ? [] : List<ProductElement>.from(json["products"]!.map((x) => ProductElement.fromJson(x))),
    totalProductQuantities: json["total_product_quantities"],
    productQuantities: json["product_quantities"],
    assets: json["assets"] == null ? [] : List<dynamic>.from(json["assets"]!.map((x) => x)),
    orderDate: json["order_date"],
    productRate: json["product_rate"]?.toDouble(),
    totalBill: json["total_bill"]?.toDouble(),
    collectPayment: json["collect_payment"],
  );

  Map<String, dynamic> toJson() => {
    "routine_id": routineId,
    "type": type,
    "order_id": orderId,
    "otp": otp,
    "name": name,
    "routine_time": routineTime,
    "delivery_time": deliveryTime,
    "poc_name": pocName,
    "poc_mobile": pocMobile,
    "address": address,
    "distance": distance,
    "latitude": latitude,
    "longitude": longitude,
    "status": status,
    "status_code": statusCode,
    "service_time": serviceTime,
    "quantity": quantity,
    "payment_mode": paymentMode,
    "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
    "total_product_quantities": totalProductQuantities,
    "product_quantities": productQuantities,
    "assets": assets == null ? [] : List<dynamic>.from(assets!.map((x) => x)),
    "order_date": orderDate,
    "product_rate": productRate,
    "total_bill": totalBill,
    "collect_payment": collectPayment,
  };
}

class ProductElement {
  String? product;
  String? category;
  int? catId;
  int? productId;
  String? quantity;

  ProductElement({
    this.product,
    this.category,
    this.catId,
    this.productId,
    this.quantity,
  });

  factory ProductElement.fromJson(Map<String, dynamic> json) => ProductElement(
    product: json["product"],
    category: json["category"],
    catId: json["catId"],
    productId: json["product_id"],
    quantity: json["quantity"],
  );

  Map<String, dynamic> toJson() => {
    "product": product,
    "category": category,
    "catId": catId,
    "product_id": productId,
    "quantity": quantity,
  };
}

class Vehicle {
  int? id;
  String? regNumber;
  String? make;
  String? model;
  int? tankCapacity;
  int? availableQuantity;
  int? currentOdometer;
  int? currentDuLeft;
  int? currentDuRight;

  Vehicle({
    this.id,
    this.regNumber,
    this.make,
    this.model,
    this.tankCapacity,
    this.availableQuantity,
    this.currentOdometer,
    this.currentDuLeft,
    this.currentDuRight,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
    id: json["id"],
    regNumber: json["reg_number"],
    make: json["make"],
    model: json["model"],
    tankCapacity: json["tank_capacity"],
    availableQuantity: json["available_quantity"],
    currentOdometer: json["current_odometer"],
    currentDuLeft: json["current_du_left"],
    currentDuRight: json["current_du_right"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "reg_number": regNumber,
    "make": make,
    "model": model,
    "tank_capacity": tankCapacity,
    "available_quantity": availableQuantity,
    "current_odometer": currentOdometer,
    "current_du_left": currentDuLeft,
    "current_du_right": currentDuRight,
  };
}
