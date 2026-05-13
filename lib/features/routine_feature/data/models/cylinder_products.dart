

import 'package:hive/hive.dart';

part 'cylinder_products.g.dart';

@HiveType(typeId: 11)
class CylinderProducts {
  @HiveField(1)
  String product;
  @HiveField(2)
  String quantity;
  @HiveField(3)
  String category;

  CylinderProducts({required this.product,required this.quantity,required this.category});

  factory CylinderProducts.fromMap(Map<String, dynamic> value) {
    return CylinderProducts(
      product: value['product'],
      quantity: value['quantity'],
      category: value['category'],
    );
  }

}