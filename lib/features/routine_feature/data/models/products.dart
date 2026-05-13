
import 'package:hive/hive.dart';
part 'products.g.dart';




@HiveType(typeId: 8)
class Products {
 @HiveField(1)
 String product;
 @HiveField(2)
 String quantity;
 @HiveField(3)
 String category;

 Products({
  required this.product,
  required this.quantity,
  required this.category,

});

 @override
 String toString(){
  return 'Products{product: $product,quantity: $quantity,category: $category}';
 }

 factory Products.fromMap(Map<String, dynamic> value) {
  return Products(
      product: value['product'],
      quantity: value['quantity'],
      category: value['category'],
  );
 }


}