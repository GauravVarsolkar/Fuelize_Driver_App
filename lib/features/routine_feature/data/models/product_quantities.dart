

import 'package:hive/hive.dart';
part 'product_quantities.g.dart';

@HiveType(typeId: 9)
class ProductQuantities{
  @HiveField(1)
  String Cylinder;

  ProductQuantities({
    required this.Cylinder,
});

  @override
  String toString(){
    return 'ProductQuantities{Cylinder: $Cylinder}';
  }

  factory ProductQuantities.fromMap(Map<String, dynamic> value) {
    return ProductQuantities(
      Cylinder: value['Cylinder'],
    );
  }

}