// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_quantities.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProductQuantitiesAdapter extends TypeAdapter<ProductQuantities> {
  @override
  final int typeId = 9;

  @override
  ProductQuantities read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProductQuantities(
      Cylinder: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ProductQuantities obj) {
    writer
      ..writeByte(1)
      ..writeByte(1)
      ..write(obj.Cylinder);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductQuantitiesAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
