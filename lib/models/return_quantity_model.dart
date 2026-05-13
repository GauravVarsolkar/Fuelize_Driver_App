

class ReturnQuantityModel{
  String? productName;
  String? quantity;

  @override
  String toString(){
    return 'ReturnQuantity{productName: $productName, quantity: $quantity}';
  }

  Map<String, dynamic> toMap(){
    return {
      'product_name': productName,
      'return_quantity': quantity
    };
  }


  ReturnQuantityModel({this.productName,this.quantity});


}