class ProductDetails {
  final int id;
  final String name;


  ProductDetails({
    required this.id,
    required this.name,
  });


  @override
  String toString() {
    return 'ProductDetails{id: $id, name: $name}';
  }

  factory ProductDetails.fromMap(Map<String, dynamic> data) {
    return ProductDetails(
      id: data['id'] is int
          ? data['id']
          : int.tryParse((data['id'] ?? '0').toString()) ?? 0,
      name: (data['name'] ?? '').toString(),
    );
  }
}
